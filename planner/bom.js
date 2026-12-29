/* Смета: сколько сырья и деталей нужно на выбранные машины. Чистый счёт без DOM — его же гоняет tools/bom.py через node.
   D — data.json конструктора: def (рецепт по умолчанию), rank (меньше — раньше и дешевле), raw, tools, build, bucket.
   list — [{k: ключ многоблока или id предмета, q, p: {параметр: число}, a: {№ детали: № варианта}}], choice — {предмет: рецепт | -1 (сырьё)} */
(function (G) {
  'use strict';
  function Bom(D) {
    var pos = {}, under = {}, raw = {}, star = /:\*$/;
    D.items.forEach(function (a, i) { pos[a[0]] = i; });
    D.items.forEach(function (a, i) {
      var p = a[0].lastIndexOf(':'), w = p > 0 ? pos[a[0].slice(0, p) + ':*'] : null;
      if (w != null && w !== i) (under[w] = under[w] || []).push(i);
    });
    D.raw.forEach(function (i) { raw[i] = 1; });
    function best(a) { return a.reduce(function (m, i) { return D.rank[i] < D.rank[m] ? i : m; }); }
    function concrete(i) { return star.test(D.items[i][0]) && under[i] ? best(under[i]) : i; }   // «доски (любой вид)» -> самые дешёвые
    function pick(opts) { return best(opts.map(concrete)); }

    // ---------- состав записи: узел + детали многоблока
    function params(b, e) {
      var v = {};
      b.p.forEach(function (p) { var x = e.p && e.p[p[0]] != null ? e.p[p[0]] : p[5]; v[p[0]] = Math.max(p[3], Math.min(p[4], Math.round(x) || 0)); });
      if (b.cap) v[b.cap[0]] = Math.min(v[b.cap[0]], b.cap[1][alt(e, 0, b.c[0])]);      // силос: высота по стенке
      if (v.c != null && v.n > v.c) v.n = v.c;                                          // газовая: ступеней не больше, чем у компрессора
      return v;
    }
    function alt(e, j, c) { var x = e.a && e.a[j] || 0; return x < c[0].length ? x : 0; }
    function parts(e) {
      var b = D.build[e.k], out = [];
      if (!b) return pos[e.k] != null ? [[pos[e.k], 1]] : [];
      var v = params(b, e);
      if (b.i != null) out.push([b.i, 1]);
      b.c.forEach(function (c, j) {
        var n = c[1];
        for (var k in c[2]) n += c[2][k] * v[k];
        if (n > 0) out.push([c[0][alt(e, j, c)], n]);
      });
      return out;
    }

    // ---------- счёт
    function isTool(r, j) { var t = D.tools[r]; return !!t && t.indexOf(j) >= 0; }
    function outOf(r, i) { // сколько предмета i за цикл (шанс — в среднем)
      var n = 0;
      D.recipes[r][2].forEach(function (o) { if (o[0] === i) n += o[1] * (o.length > 2 ? o[2] : 1); });
      return n;
    }
    function inputs(r) { // [[предмет, на цикл]] — инструмент отдельно, у ведра считаем жидкость
      var ins = [], tools = [];
      D.recipes[r][1].forEach(function (inp, j) {
        var i = pick(inp[0]);
        if (!isTool(r, j)) { ins.push([i, inp[1]]); return; }
        tools.push([i, inp[1]]);
        if (D.bucket[i] != null) ins.push([D.bucket[i], 1000 * inp[1]]);
      });
      return { ins: ins, tools: tools };
    }
    function calc(list, choice) {
      var want = {}, top = {}, loops = {}, how, order;
      list.forEach(function (e) { parts(e).forEach(function (p) { want[p[0]] = (want[p[0]] || 0) + p[1] * e.q; top[p[0]] = 1; }); });
      function recipe(i) {
        if (loops[i]) return -1;
        if (choice[i] != null) return choice[i];
        return raw[i] && !top[i] ? -1 : D.def[i];
      }
      function walk() { // обход в глубину; петлю даёт только ручной выбор — его и отменяем
        how = {}; order = [];
        var state = {}, stack = [], bad = null;
        function go(i) {
          if (bad || state[i] === 2) return;
          if (state[i] === 1) { bad = stack.slice(stack.indexOf(i)); return; }
          state[i] = 1; stack.push(i);
          var r = how[i] = recipe(i);
          if (r >= 0) inputs(r).ins.forEach(function (x) { go(x[0]); });
          stack.pop(); state[i] = 2; order.push(i);
        }
        for (var k in want) go(+k);
        if (!bad) return true;
        var mine = bad.filter(function (i) { return choice[i] != null; });
        loops[mine.length ? mine[mine.length - 1] : bad[bad.length - 1]] = 1;
        return false;
      }
      while (!walk()) { /* петля снята — ещё раз */ }
      var need = {}, R = { raw: [], parts: [], mach: {}, tools: {}, left: {}, loops: loops };
      for (var k in want) need[k] = want[k];
      for (var z = order.length - 1; z >= 0; z--) { // от машин к сырью: к предмету приходим, когда весь спрос на него собран
        var i = order[z], n = need[i], r = how[i];
        if (!(n > 0)) continue;
        if (D.items[i][0].charAt(0) !== '~') n = Math.ceil(n - 1e-9);   // поташ на 4 партии, платина на 64 — расход дробный, берём целыми
        if (r < 0) { R.raw.push({ i: i, n: n, top: !!top[i] }); continue; }
        var per = outOf(r, i), c = Math.ceil(n / per - 1e-9), x = inputs(r), m = D.recipes[r][0], t = D.recipes[r][3];
        R.parts.unshift({ i: i, n: n, c: c, r: r, top: !!top[i] });
        if (c * per - n > 1e-9) R.left[i] = (R.left[i] || 0) + c * per - n;
        D.recipes[r][2].forEach(function (o) { if (o[0] !== i) R.left[o[0]] = (R.left[o[0]] || 0) + c * o[1] * (o.length > 2 ? o[2] : 1); });
        x.ins.forEach(function (a) { need[a[0]] = (need[a[0]] || 0) + a[1] * c; });
        x.tools.forEach(function (a) { R.tools[a[0]] = Math.max(R.tools[a[0]] || 0, a[1]); });
        m = R.mach[m] = R.mach[m] || { c: 0, t: 0 }; m.c += c; m.t += c * t / (D.par[r] || 1);
      }
      return R;
    }
    return { calc: calc, parts: parts, params: params, alt: alt, pick: pick, isRaw: function (i) { return !!raw[i]; }, pos: pos };
  }
  G.ZavodBom = Bom;
  if (typeof module !== 'undefined') module.exports = Bom;
})(typeof window !== 'undefined' ? window : globalThis);
