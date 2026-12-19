/* Конструктор цепочек Zavod — ванильный JS, без библиотек (tools/planner.py кладёт рядом data.json и atlas.webp).
   Узел = рецепт на холсте, rate = циклов в минуту. Связь = выход узла -> вход узла (тот же предмет или из списка вариантов).
   Поток выхода делится между связями пропорционально спросу входов. */
(function () {
  'use strict';
  var root = document.getElementById('pl');
  if (!root) return;
  var LANG = root.dataset.lang, BASE = root.dataset.root, VER = root.dataset.v, RU = LANG === 'ru';
  var D, ITEMS = [], PROD = {}, CONS = {}, WILD = {}, RKEY = {}, LKEY = {}, ICS = 32;
  var $ = function (id) { return document.getElementById(id); };
  var view = $('view'), nodesEl = $('nodes'), wires = $('wires'), sum = $('sum'), side = $('rec'), res = $('res'), msg = $('msg');
  var world = document.createElement('div');
  world.id = 'world';
  view.insertBefore(world, view.firstChild);
  world.appendChild(wires); world.appendChild(nodesEl);
  var st = { nodes: [], links: [], seq: 1, pan: { x: 40, y: 40 }, zoom: 1, sel: null };

  function T(k) { return D.ui[k] ? D.ui[k][RU ? 0 : 1] : k; }
  function el(tag, cls, txt) { var e = document.createElement(tag); if (cls) e.className = cls; if (txt != null) e.textContent = txt; return e; }
  function fmt(x) {
    if (!isFinite(x)) return '∞';
    var a = Math.abs(x);
    if (a >= 1000) return Math.round(x).toLocaleString(RU ? 'ru' : 'en');
    if (a >= 100) return String(Math.round(x));
    if (a >= 10) return String(Math.round(x * 10) / 10);
    if (a > 0 && a < 0.1) return String(Number(x.toPrecision(2)));
    return String(Math.round(x * 100) / 100);
  }
  function iname(i) { var it = ITEMS[i]; return it ? (RU ? it.ru : it.en) : '?'; }
  function isFluid(i) { return ITEMS[i].id.charAt(0) === '~'; }
  function unit(i) { return isFluid(i) ? ' mB' : ''; }
  function note(r) { return r[4] && (RU || !/[а-яё]/i.test(r[4])); }   // русские примечания — только на русской странице
  function modeOf(n) { var k = D.recipes[n][5], x = k && D.modes[k]; return x ? ' · ' + (RU ? x[1] : x[0]) : ''; }
  function mname(m) { var x = D.machines[m]; return x ? (RU ? x[1] : x[0]) : m; }

  // ---------- иконки
  function icon(i, big) {
    var it = ITEMS[i], s = el('span', 'ic' + (big ? ' big' : ''));
    if (it && it.ic >= 0) {
      var c = D.cols, x = (it.ic % c) * ICS, y = Math.floor(it.ic / c) * ICS;
      s.style.backgroundPosition = (-x) + 'px ' + (-y) + 'px';
    } else {
      s.classList.add('none');
      var n = iname(i) || '?', h = 0;
      for (var k = 0; k < n.length; k++) h = (h * 31 + n.charCodeAt(k)) % 360;
      s.style.background = 'hsl(' + h + ',30%,32%)';
      s.textContent = (it && it.id.charAt(0) === '~') ? '≈' : n.charAt(0).toUpperCase();
    }
    s.title = iname(i);
    return s;
  }
  function machineIcon(m) {
    var x = D.machines[m];
    if (x && x[3]) { var im = el('img', 'mic'); im.src = BASE + 'img/' + x[3]; im.alt = ''; im.loading = 'lazy'; return im; }
    if (x && x[2] != null) return icon(x[2]);
    var s = el('span', 'ic none', '⚙'); s.style.background = '#3a3d44'; return s;
  }

  // ---------- данные
  function prep() {
    D.items.forEach(function (a, n) {
      ITEMS.push({ id: a[0], en: a[1], ru: a[2], ic: a[3], s: (a[1] + ' ' + a[2] + ' ' + a[0]).toLowerCase() });
      if (/:\*$/.test(a[0])) WILD[a[0].slice(0, -1)] = n;
    });
    D.recipes.forEach(function (r, n) {
      r[2].forEach(function (o) { (PROD[o[0]] = PROD[o[0]] || []).push(n); });
      r[1].forEach(function (inp) { inp[0].forEach(function (i) { (CONS[i] = CONS[i] || []).push(n); }); });
      var k = rkey(n); RKEY[k] = n; k = loose(k); if (LKEY[k] == null) LKEY[k] = n;
    });
    for (var k in CONS) CONS[k] = uniq(CONS[k]);
  }
  function uniq(a) { var s = {}, o = []; a.forEach(function (x) { if (!s[x]) { s[x] = 1; o.push(x); } }); return o; }
  function rkey(n) {
    var r = D.recipes[n];
    return r[0] + '|' + r[2].map(function (o) { return ITEMS[o[0]].id + '*' + o[1]; }).join(',') + '|' +
      r[1].map(function (i) { return ITEMS[i[0][0]].id + '*' + i[1]; }).join(',');
  }
  // старые ссылки: режимы были отдельными машинами, одинаковые предметы — с разной метой («*», 0, урон)
  function loose(k) { return k.replace(/^[^|]+/, function (m) { return D.modes[m] ? D.alias[m] : m; }).replace(/:(\*|\d+)(?=\*)/g, ''); }
  function prefix(i) { var id = ITEMS[i].id, p = id.lastIndexOf(':'); return p > 0 ? id.slice(0, p + 1) : null; }
  function producersOfInput(inp) {
    var out = [];
    inp[0].forEach(function (i) {
      out = out.concat(PROD[i] || []);
      if (/:\*$/.test(ITEMS[i].id)) {
        var p = ITEMS[i].id.slice(0, -1);
        for (var k in PROD) if (ITEMS[k].id.indexOf(p) === 0) out = out.concat(PROD[k]);
      }
    });
    return uniq(out);
  }
  function consumersOf(i) {
    var out = (CONS[i] || []).slice(), p = prefix(i);
    if (p && WILD[p] != null) out = out.concat(CONS[WILD[p]] || []);
    return uniq(out);
  }
  function accepts(inp, item) {
    if (inp[0].indexOf(item) >= 0) return true;
    var p = prefix(item);
    return !!(p && WILD[p] != null && inp[0].indexOf(WILD[p]) >= 0);
  }
  function cyc(n) { var t = D.recipes[n][3]; return t > 0 ? 1200 / t : 0; } // циклов в минуту одной машины

  // ---------- состояние
  function node(id) { for (var k = 0; k < st.nodes.length; k++) if (st.nodes[k].id === id) return st.nodes[k]; return null; }
  function addNode(r, x, y, rate) {
    var n = { id: st.seq++, r: r, x: Math.round(x), y: Math.round(y), rate: rate != null ? rate : (cyc(r) || 1) };
    st.nodes.push(n); st.sel = n.id; return n;
  }
  function addLink(a, o, b, i) {
    if (a === b) return false;
    var item = D.recipes[node(a).r][2][o][0];
    if (!accepts(D.recipes[node(b).r][1][i], item)) return false;
    for (var k = 0; k < st.links.length; k++) { var l = st.links[k]; if (l.a === a && l.o === o && l.b === b && l.i === i) return false; }
    st.links.push({ a: a, o: o, b: b, i: i }); return true;
  }
  function removeNode(id) {
    st.nodes = st.nodes.filter(function (n) { return n.id !== id; });
    st.links = st.links.filter(function (l) { return l.a !== id && l.b !== id; });
    if (st.sel === id) st.sel = null;
  }

  // ---------- расчёт потоков
  function flows() {
    var F = { inDem: {}, inSup: {}, outP: {}, outUse: {}, link: [] }, k;
    st.nodes.forEach(function (n) {
      var r = D.recipes[n.r];
      r[1].forEach(function (inp, i) { F.inDem[n.id + ':' + i] = n.rate * inp[1]; F.inSup[n.id + ':' + i] = 0; });
      r[2].forEach(function (o, i) { F.outP[n.id + ':' + i] = n.rate * o[1] * (o.length > 2 ? o[2] : 1); F.outUse[n.id + ':' + i] = 0; });
    });
    var byOut = {}, inLinks = {};
    st.links.forEach(function (l) { (byOut[l.a + ':' + l.o] = byOut[l.a + ':' + l.o] || []).push(l); (inLinks[l.b + ':' + l.i] = inLinks[l.b + ':' + l.i] || []).push(l); });
    st.links.forEach(function (l) { l.q = 0; });
    for (k in byOut) {
      var ls = byOut[k], P = F.outP[k] || 0, dem = 0;
      // спрос входа делится между его поставщиками поровну
      ls.forEach(function (l) { l.d = (F.inDem[l.b + ':' + l.i] || 0) / inLinks[l.b + ':' + l.i].length; dem += l.d; });
      ls.forEach(function (l) { l.q = dem > 0 ? P * l.d / dem : P / ls.length; F.inSup[l.b + ':' + l.i] += l.q; F.outUse[k] += Math.min(l.q, l.d); });
    }
    return F;
  }

  // ---------- подгонка: от стоков назад (стоки — узлы без исходящих связей или выделенный)
  function balance() {
    var fixed = {}, has = {};
    st.links.forEach(function (l) { has[l.a] = 1; });
    st.nodes.forEach(function (n) { if (!has[n.id] || n.id === st.sel) fixed[n.id] = 1; });
    for (var it = 0; it < 60; it++) {
      var changed = false, inLinks = {};
      st.links.forEach(function (l) { (inLinks[l.b + ':' + l.i] = inLinks[l.b + ':' + l.i] || []).push(l); });
      st.nodes.forEach(function (n) {
        if (fixed[n.id]) return;
        var r = D.recipes[n.r], need = 0;
        r[2].forEach(function (o, oi) {
          var per = o[1] * (o.length > 2 ? o[2] : 1), want = 0;
          st.links.forEach(function (l) {
            if (l.a !== n.id || l.o !== oi) return;
            var b = node(l.b); want += b.rate * D.recipes[b.r][1][l.i][1] / inLinks[l.b + ':' + l.i].length;
          });
          if (per > 0) need = Math.max(need, want / per);
        });
        if (Math.abs(need - n.rate) > 1e-9) { n.rate = need; changed = true; }
      });
      if (!changed) break;
    }
  }

  // ---------- отрисовка узлов
  function render() {
    nodesEl.textContent = '';
    var F = flows();
    $('empty').style.display = st.nodes.length ? 'none' : '';
    st.nodes.forEach(function (n) { nodesEl.appendChild(nodeEl(n, F)); });
    applyView();
    requestAnimationFrame(function () { drawWires(F); });
    summary(F);
    save();
  }
  function nodeEl(n, F) {
    var r = D.recipes[n.r], m = D.machines[r[0]] || [], e = el('div', 'node' + (st.sel === n.id ? ' sel' : ''));
    e.style.left = n.x + 'px'; e.style.top = n.y + 'px'; e.dataset.id = n.id;
    var hd = el('div', 'hd');
    hd.appendChild(machineIcon(r[0]));
    var nm = el(m[5] ? 'a' : 'span', 'mn', mname(r[0]) + modeOf(n.r));
    if (m[5]) { nm.href = BASE + (RU ? '' : 'en/') + m[5]; nm.target = '_blank'; }
    hd.appendChild(nm);
    if (m[4]) hd.appendChild(el('span', 'era', T('era') + ' ' + m[4]));
    var x = el('button', 'x', '×'); x.title = T('del');
    x.onclick = function (ev) { ev.stopPropagation(); removeNode(n.id); render(); };
    hd.appendChild(x);
    e.appendChild(hd);
    var bd = el('div', 'bd'), ci = el('div', 'col in'), co = el('div', 'col out');
    r[1].forEach(function (inp, i) {
      var k = n.id + ':' + i, dem = F.inDem[k], sup = F.inSup[k], linked = st.links.some(function (l) { return l.b === n.id && l.i === i; });
      var row = el('div', 'pt' + (linked ? (sup < dem * 0.999 ? ' short' : sup > dem * 1.001 ? ' over' : ' ok') : ''));
      var dot = el('span', 'dot'); dot.dataset.port = 'i:' + n.id + ':' + i; row.appendChild(dot);
      row.appendChild(icon(inp[0][0]));
      var tx = el('span', 'q', fmt(dem) + unit(inp[0][0]));
      if (linked && Math.abs(sup - dem) > dem * 0.001) tx.textContent += ' (' + fmt(sup) + ')';
      row.appendChild(tx);
      row.title = (inp[0].length > 1 ? T('any') + ': ' + inp[0].map(iname).join(', ') : iname(inp[0][0])) + ' — ' + T('expand');
      row.onclick = function () { pickFor(n.id, i); };
      ci.appendChild(row);
    });
    r[2].forEach(function (o, i) {
      var k = n.id + ':' + i, P = F.outP[k], used = F.outUse[k], linked = st.links.some(function (l) { return l.a === n.id && l.o === i; });
      var row = el('div', 'pt' + (linked ? (P > used * 1.001 ? ' over' : ' ok') : ''));
      row.appendChild(el('span', 'q', fmt(P) + unit(o[0]) + (o.length > 2 ? ' · ' + Math.round(o[2] * 100) + '%' : '')));
      row.appendChild(icon(o[0]));
      var dot = el('span', 'dot'); dot.dataset.port = 'o:' + n.id + ':' + i; row.appendChild(dot);
      row.title = iname(o[0]);
      row.onclick = function () { useOf(n.id, i); };
      co.appendChild(row);
    });
    bd.appendChild(ci); bd.appendChild(el('div', 'arr', '→')); bd.appendChild(co);
    e.appendChild(bd);
    var ft = el('div', 'ft'), inp = el('input'); inp.type = 'number'; inp.min = '0'; inp.step = 'any';
    inp.value = String(Math.round(n.rate * 1000) / 1000);
    inp.onchange = function () { var v = parseFloat(inp.value); if (v >= 0) { n.rate = v; render(); } };
    ft.appendChild(inp); ft.appendChild(el('span', 'dim', T('rate')));
    var c = cyc(n.r);
    if (c > 0) {
      var mi = el('input', 'mi'); mi.type = 'number'; mi.min = '0'; mi.step = 'any';
      mi.value = String(Math.round(n.rate / c * 100) / 100);
      mi.title = (D.recipes[n.r][3] / 20) + ' ' + T('ticks');
      mi.onchange = function () { var v = parseFloat(mi.value); if (v >= 0) { n.rate = v * c; render(); } };
      ft.appendChild(mi); ft.appendChild(el('span', 'dim', T('mach')));
    } else if (r[0] === 'crafting') ft.appendChild(el('span', 'dim', '· ' + T('manual')));
    if (note(r)) { var nt = el('div', 'note', r[4]); e.appendChild(ft); e.appendChild(nt); } else e.appendChild(ft);
    hd.onpointerdown = function (ev) { if (ev.target.tagName === 'BUTTON' || ev.target.tagName === 'A') return; dragNode(ev, n, e); };
    e.onpointerdown = function (ev) { if (st.sel !== n.id) { st.sel = n.id; markSel(); } ev.stopPropagation(); };
    return e;
  }
  function markSel() { Array.prototype.forEach.call(nodesEl.children, function (c) { c.classList.toggle('sel', +c.dataset.id === st.sel); }); }

  // ---------- провода
  function portPos(key) {
    var d = nodesEl.querySelector('[data-port="' + key + '"]');
    if (!d) return null;
    var a = d.getBoundingClientRect(), w = world.getBoundingClientRect();
    return { x: (a.left + a.width / 2 - w.left) / st.zoom, y: (a.top + a.height / 2 - w.top) / st.zoom };
  }
  function path(a, b) {
    var dx = Math.max(40, Math.abs(b.x - a.x) / 2);
    return 'M' + a.x + ',' + a.y + ' C' + (a.x + dx) + ',' + a.y + ' ' + (b.x - dx) + ',' + b.y + ' ' + b.x + ',' + b.y;
  }
  function drawWires(F) {
    wires.textContent = '';
    st.links.forEach(function (l) {
      var a = portPos('o:' + l.a + ':' + l.o), b = portPos('i:' + l.b + ':' + l.i);
      if (!a || !b) return;
      var p = document.createElementNS('http://www.w3.org/2000/svg', 'path');
      p.setAttribute('d', path(a, b));
      var cls = l.q < l.d * 0.999 ? 'short' : l.q > l.d * 1.001 ? 'over' : 'ok';
      p.setAttribute('class', 'w ' + cls);
      var t = document.createElementNS('http://www.w3.org/2000/svg', 'title');
      t.textContent = iname(D.recipes[node(l.a).r][2][l.o][0]) + ': ' + fmt(l.q) + ' / ' + fmt(l.d) + T('per');
      p.appendChild(t);
      p.addEventListener('dblclick', function () { st.links.splice(st.links.indexOf(l), 1); render(); });
      wires.appendChild(p);
    });
  }

  // ---------- вид: сдвиг и масштаб
  function applyView() { world.style.transform = 'translate(' + st.pan.x + 'px,' + st.pan.y + 'px) scale(' + st.zoom + ')'; }
  view.addEventListener('wheel', function (ev) {
    ev.preventDefault();
    var r = view.getBoundingClientRect(), mx = ev.clientX - r.left, my = ev.clientY - r.top;
    var z = Math.min(2, Math.max(0.25, st.zoom * (ev.deltaY < 0 ? 1.1 : 1 / 1.1)));
    st.pan.x = mx - (mx - st.pan.x) * z / st.zoom; st.pan.y = my - (my - st.pan.y) * z / st.zoom; st.zoom = z;
    applyView(); save();
  }, { passive: false });
  view.addEventListener('pointerdown', function (ev) {
    var dot = ev.target.closest && ev.target.closest('.dot');
    if (dot) return dragWire(ev, dot);
    if (ev.target !== view && ev.target !== world && ev.target !== wires && ev.target !== nodesEl && ev.target.id !== 'empty') return;
    st.sel = null; markSel();
    var sx = ev.clientX, sy = ev.clientY, px = st.pan.x, py = st.pan.y;
    view.setPointerCapture(ev.pointerId);
    function mv(e) { st.pan.x = px + e.clientX - sx; st.pan.y = py + e.clientY - sy; applyView(); }
    function up() { view.removeEventListener('pointermove', mv); view.removeEventListener('pointerup', up); save(); }
    view.addEventListener('pointermove', mv); view.addEventListener('pointerup', up);
  });
  function dragNode(ev, n, e) {
    ev.preventDefault(); ev.stopPropagation();
    st.sel = n.id; markSel();
    var sx = ev.clientX, sy = ev.clientY, nx = n.x, ny = n.y, F = null;
    function mv(m) { n.x = Math.round(nx + (m.clientX - sx) / st.zoom); n.y = Math.round(ny + (m.clientY - sy) / st.zoom); e.style.left = n.x + 'px'; e.style.top = n.y + 'px'; drawWires(F || (F = flows())); }
    function up() { document.removeEventListener('pointermove', mv); document.removeEventListener('pointerup', up); save(); }
    document.addEventListener('pointermove', mv); document.addEventListener('pointerup', up);
  }
  function dragWire(ev, dot) {
    ev.preventDefault(); ev.stopPropagation();
    var k = dot.dataset.port.split(':'), from = portPos(dot.dataset.port), moved = false;
    var tmp = document.createElementNS('http://www.w3.org/2000/svg', 'path');
    tmp.setAttribute('class', 'w tmp'); wires.appendChild(tmp);
    function at(e) { var w = world.getBoundingClientRect(); return { x: (e.clientX - w.left) / st.zoom, y: (e.clientY - w.top) / st.zoom }; }
    function mv(e) { moved = true; var p = at(e); tmp.setAttribute('d', k[0] === 'o' ? path(from, p) : path(p, from)); }
    function up(e) {
      document.removeEventListener('pointermove', mv); document.removeEventListener('pointerup', up);
      tmp.remove();
      var t = document.elementFromPoint(e.clientX, e.clientY), d = t && t.closest && (t.closest('.dot') || (t.closest('.pt') && t.closest('.pt').querySelector('.dot')));
      if (!moved) { if (k[0] === 'i') pickFor(+k[1], +k[2]); else useOf(+k[1], +k[2]); return; }
      if (!d) return;
      var q = d.dataset.port.split(':');
      if (q[0] === k[0]) return;
      var o = k[0] === 'o' ? k : q, i = k[0] === 'o' ? q : k;
      if (addLink(+o[1], +o[2], +i[1], +i[2])) render(); else flash('×');
    }
    document.addEventListener('pointermove', mv); document.addEventListener('pointerup', up);
  }
  function fit() {
    if (!st.nodes.length) return;
    var x0 = 1e9, y0 = 1e9, x1 = -1e9, y1 = -1e9;
    Array.prototype.forEach.call(nodesEl.children, function (c) {
      var n = node(+c.dataset.id); x0 = Math.min(x0, n.x); y0 = Math.min(y0, n.y);
      x1 = Math.max(x1, n.x + c.offsetWidth); y1 = Math.max(y1, n.y + c.offsetHeight);
    });
    var W = view.clientWidth, H = view.clientHeight;
    st.zoom = Math.min(1.25, Math.max(0.25, Math.min((W - 40) / (x1 - x0), (H - 40) / (y1 - y0))));
    st.pan.x = (W - (x1 - x0) * st.zoom) / 2 - x0 * st.zoom; st.pan.y = (H - (y1 - y0) * st.zoom) / 2 - y0 * st.zoom;
    applyView(); render();
  }
  document.addEventListener('keydown', function (ev) {
    if ((ev.key === 'Delete' || ev.key === 'Backspace') && st.sel && !/INPUT|TEXTAREA/.test(document.activeElement.tagName)) {
      removeNode(st.sel); render();
    }
  });

  // ---------- место для нового узла рядом
  function nearFree(x, y) {
    for (var t = 0; t < 30; t++) {
      var hit = st.nodes.some(function (n) { return Math.abs(n.x - x) < 260 && Math.abs(n.y - y) < 200; });
      if (!hit) return { x: x, y: y };
      y += 210;
    }
    return { x: x, y: y };
  }
  function centre() { return { x: (view.clientWidth / 2 - st.pan.x) / st.zoom - 130, y: (view.clientHeight / 3 - st.pan.y) / st.zoom }; }

  // ---------- боковая панель: поиск, рецепты
  function recipeCard(n, onAdd) {
    var r = D.recipes[n], c = el('div', 'rc'), h = el('div', 'rh');
    h.appendChild(machineIcon(r[0])); h.appendChild(el('b', null, mname(r[0]) + modeOf(n)));
    if (r[3] > 0) h.appendChild(el('span', 'dim', ' ' + fmt(r[3] / 20) + ' s'));
    var b = el('button', 'add', '+ ' + T('add')); b.onclick = function () { onAdd(n); };
    h.appendChild(b);
    c.appendChild(h);
    var ln = el('div', 'rl');
    r[1].forEach(function (inp) { var s = el('span', 'st'); s.appendChild(icon(inp[0][0])); s.appendChild(el('i', null, fmt(inp[1]) + unit(inp[0][0]))); s.title = inp[0].length > 1 ? T('any') + ': ' + inp[0].map(iname).join(', ') : iname(inp[0][0]); ln.appendChild(s); });
    ln.appendChild(el('span', 'arr', '→'));
    r[2].forEach(function (o) { var s = el('span', 'st'); s.appendChild(icon(o[0])); s.appendChild(el('i', null, fmt(o[1]) + unit(o[0]) + (o.length > 2 ? ' ' + Math.round(o[2] * 100) + '%' : ''))); s.title = iname(o[0]); ln.appendChild(s); });
    c.appendChild(ln);
    if (note(r)) c.appendChild(el('div', 'note', r[4]));
    return c;
  }
  function list(title, ns, onAdd) {
    side.textContent = '';
    side.appendChild(el('h4', null, title));
    if (!ns.length) { side.appendChild(el('p', 'dim', T('none'))); return; }
    var shown = 0;
    function more() {
      ns.slice(shown, shown + 40).forEach(function (n) { side.appendChild(recipeCard(n, onAdd)); });
      shown += 40;
      if (shown < ns.length) { var b = el('button', 'more', '… ' + (ns.length - shown)); b.onclick = function () { b.remove(); more(); }; side.appendChild(b); }
    }
    more();
    side.scrollTop = 0;
  }
  function sortRec(ns) { // машины Zavod выше (ранняя эпоха первой), чужие машины, верстак ниже
    return ns.slice().sort(function (a, b) { return w(a) - w(b) || a - b; });
    function w(n) {
      var m = D.recipes[n][0], x = D.machines[m] || [];
      return m === 'crafting' ? 20 : m.indexOf('.') < 0 && m !== 'furnace' ? (x[4] || 6) : 10;
    }
  }
  function card(head, tabs, on) { // шапка + вкладки [имя, список рецептов]
    side.textContent = '';
    side.appendChild(head);
    var bar = el('div', 'tabs'), add = function (n) { var c = centre(), p = nearFree(c.x, c.y); addNode(n, p.x, p.y); render(); };
    var bs = tabs.map(function (t, k) { var b = el('button', null, t[0] + ' (' + t[1].length + ')'); b.onclick = function () { go(k); }; bar.appendChild(b); return b; });
    function go(k) {
      bs.forEach(function (b, n) { b.className = n === k ? 'on' : ''; });
      list(tabs[k][0], sortRec(tabs[k][1]), add);
      side.removeChild(side.firstChild);
      side.insertBefore(bar, side.firstChild); side.insertBefore(head, side.firstChild);
    }
    go(on);
  }
  function showItem(i) {
    for (var m in D.machines) if (D.machines[m][6] === i) return showMachine(m, 1);
    var hd = el('div', 'ih'); hd.appendChild(icon(i, true)); hd.appendChild(el('b', null, iname(i))); hd.appendChild(el('span', 'dim', ITEMS[i].id));
    var made = PROD[i] || [];
    card(hd, [[T('made'), made], [T('used'), consumersOf(i)]], made.length ? 0 : 1);
  }
  function showMachine(m, on) { // машина и её блок — одна карточка: что делает, чем делается сама, куда идёт
    var x = D.machines[m], ns = [], hd = el('div', 'ih');
    hd.appendChild(machineIcon(m)); hd.appendChild(el('b', null, mname(m)));
    D.recipes.forEach(function (r, n) { if (r[0] === m) ns.push(n); });
    var tabs = [[T('does'), ns]];
    if (x[6] != null) { hd.appendChild(el('span', 'dim', ITEMS[x[6]].id)); tabs.push([T('made'), PROD[x[6]] || []], [T('used'), consumersOf(x[6])]); }
    card(hd, tabs, on && tabs[on] && tabs[on][1].length ? on : 0);
  }
  function pickFor(nid, ii) { // чем сделать вход: новый узел слева, связь сама
    var n = node(nid), inp = D.recipes[n.r][1][ii];
    list(T('made') + ': ' + iname(inp[0][0]), sortRec(producersOfInput(inp)), function (r) {
      var p = nearFree(n.x - 330, n.y), m = addNode(r, p.x, p.y, 0);
      var oi = D.recipes[r][2].findIndex(function (o) { return accepts(inp, o[0]); });
      if (oi >= 0) addLink(m.id, oi, nid, ii);
      st.sel = nid; balance(); st.sel = m.id; render();
    });
  }
  function useOf(nid, oi) { // куда пустить выход: новый узел справа
    var n = node(nid), item = D.recipes[n.r][2][oi][0];
    list(T('used') + ': ' + iname(item), sortRec(consumersOf(item)), function (r) {
      var p = nearFree(n.x + 330, n.y), m = addNode(r, p.x, p.y);
      var ii = D.recipes[r][1].findIndex(function (inp) { return accepts(inp, item); });
      if (ii >= 0) addLink(nid, oi, m.id, ii);
      render();
    });
  }
  function search() {
    var q = $('q').value.trim().toLowerCase();
    res.textContent = '';
    if (q.length < 2) return;
    var hits = [], ms = [], own = {};
    for (var m in D.machines) {
      var x = D.machines[m];
      if ((x[0] + ' ' + x[1] + ' ' + m + (x[6] != null ? ' ' + ITEMS[x[6]].s : '')).toLowerCase().indexOf(q) >= 0) { ms.push(m); if (x[6] != null) own[x[6]] = 1; }
    }
    for (var i = 0; i < ITEMS.length; i++) { // блок машины — в строке машины, «любой вид» — не предмет
      if (!own[i] && !/:\*$/.test(ITEMS[i].id) && ITEMS[i].s.indexOf(q) >= 0 && (PROD[i] || CONS[i])) hits.push(i);
    }
    var rank = function (n) { n = n.toLowerCase(); var b = n.replace(/ \(.*\)$/, ''); return (b === q ? 0 : n.indexOf(q) === 0 ? 1 : 2) * 1000 + n.length; }; // точное имя — первым
    ms.sort(function (a, b) { return rank(mname(a)) - rank(mname(b)); });
    hits = hits.sort(function (a, b) { return rank(iname(a)) - rank(iname(b)); }).slice(0, 60);
    ms.forEach(function (m) {
      var r = el('div', 'hit mach'); r.appendChild(machineIcon(m)); r.appendChild(el('span', null, mname(m)));
      r.onclick = function () { showMachine(m); };
      res.appendChild(r);
    });
    hits.forEach(function (i) {
      var r = el('div', 'hit'); r.appendChild(icon(i)); r.appendChild(el('span', null, iname(i)));
      r.onclick = function () { showItem(i); };
      res.appendChild(r);
    });
  }

  // ---------- итог: сырьё, выход, машины
  function summary(F) {
    sum.textContent = '';
    if (!st.nodes.length) return;
    var raw = {}, outp = {}, mc = {};
    st.nodes.forEach(function (n) {
      var r = D.recipes[n.r];
      r[1].forEach(function (inp, i) { var k = n.id + ':' + i, d = F.inDem[k] - F.inSup[k]; if (d > 1e-9) raw[inp[0][0]] = (raw[inp[0][0]] || 0) + d; });
      r[2].forEach(function (o, i) { var k = n.id + ':' + i, d = F.outP[k] - F.outUse[k]; if (d > 1e-9) outp[o[0]] = (outp[o[0]] || 0) + d; });
      var c = cyc(n.r), key = r[0];
      if (!mc[key]) mc[key] = { n: 0, hand: 0 };
      if (c > 0) mc[key].n += n.rate / c; else mc[key].hand += n.rate;
    });
    function block(title, obj, cls) {
      var b = el('div', 'sb ' + cls); b.appendChild(el('h4', null, title + ', ' + T('per').replace('/', '').trim()));
      var ks = Object.keys(obj).sort(function (a, c) { return obj[c] - obj[a]; });
      if (!ks.length) b.appendChild(el('span', 'dim', T('none')));
      ks.forEach(function (k) {
        var s = el('span', 'st'); s.appendChild(icon(+k)); s.appendChild(el('i', null, fmt(obj[k]) + unit(+k))); s.title = iname(+k);
        s.onclick = function () { showItem(+k); };
        b.appendChild(s);
      });
      sum.appendChild(b);
    }
    block(T('raw'), raw, 'raw'); block(T('side'), outp, 'out');
    var b = el('div', 'sb mc'); b.appendChild(el('h4', null, T('mach')));
    Object.keys(mc).forEach(function (m) {
      var s = el('span', 'st'); s.appendChild(machineIcon(m));
      s.appendChild(el('i', null, mc[m].n > 0 ? '×' + fmt(mc[m].n) + ' (' + Math.ceil(mc[m].n - 1e-6) + ')' : fmt(mc[m].hand) + T('per')));
      s.title = mname(m); b.appendChild(s);
    });
    sum.appendChild(b);
  }

  // ---------- сохранение и ссылка
  function dump() {
    return { v: 1, n: st.nodes.map(function (n) { return [n.id, rkey(n.r), n.x, n.y, Math.round(n.rate * 1e4) / 1e4]; }),
      l: st.links.map(function (l) { return [l.a, l.o, l.b, l.i]; }), z: [Math.round(st.pan.x), Math.round(st.pan.y), Math.round(st.zoom * 100) / 100] };
  }
  function load(o) {
    st.nodes = []; st.links = []; st.seq = 1;
    (o.n || []).forEach(function (a) { var r = RKEY[a[1]]; if (r == null) r = LKEY[loose(a[1])]; if (r == null) return; st.nodes.push({ id: a[0], r: r, x: a[2], y: a[3], rate: a[4] }); st.seq = Math.max(st.seq, a[0] + 1); });
    (o.l || []).forEach(function (a) { if (node(a[0]) && node(a[2]) && D.recipes[node(a[0]).r][2][a[1]] && D.recipes[node(a[2]).r][1][a[3]]) st.links.push({ a: a[0], o: a[1], b: a[2], i: a[3] }); });
    if (o.z) { st.pan = { x: o.z[0], y: o.z[1] }; st.zoom = o.z[2] || 1; }
    st.sel = null;
  }
  var saveT = 0;
  function save() {
    clearTimeout(saveT);
    saveT = setTimeout(function () { try { localStorage.setItem('zavod-planner', JSON.stringify(dump())); } catch (e) { /* хранилище недоступно */ } }, 300);
  }
  function b64(u8) { var s = ''; for (var i = 0; i < u8.length; i++) s += String.fromCharCode(u8[i]); return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, ''); }
  function unb64(s) { s = s.replace(/-/g, '+').replace(/_/g, '/'); var b = atob(s), u = new Uint8Array(b.length); for (var i = 0; i < b.length; i++) u[i] = b.charCodeAt(i); return u; }
  function pipe(u8, Stream) { return new Response(new Blob([u8]).stream().pipeThrough(new Stream('deflate-raw'))).arrayBuffer().then(function (b) { return new Uint8Array(b); }); }
  function share() {
    var raw = new TextEncoder().encode(JSON.stringify(dump()));
    var done = function (h) {
      history.replaceState(null, '', location.pathname + '#' + h);
      var url = location.href;
      (navigator.clipboard ? navigator.clipboard.writeText(url) : Promise.reject()).then(function () { flash(T('copied')); }, function () { prompt(T('share'), url); });
    };
    if (window.CompressionStream) pipe(raw, CompressionStream).then(function (z) { done('z=' + b64(z)); });
    else done('j=' + b64(raw));
  }
  function fromHash() {
    var h = location.hash.slice(1);
    if (/^z=/.test(h) && window.DecompressionStream) return pipe(unb64(h.slice(2)), DecompressionStream).then(function (u) { return JSON.parse(new TextDecoder().decode(u)); });
    if (/^j=/.test(h)) return Promise.resolve(JSON.parse(new TextDecoder().decode(unb64(h.slice(2)))));
    return Promise.resolve(null);
  }
  function flash(t) { msg.textContent = t; clearTimeout(flash.t); flash.t = setTimeout(function () { msg.textContent = ''; }, 2000); }

  // ---------- пример: серная кислота свинцовой камерой
  function example() {
    st.nodes = []; st.links = []; st.seq = 1;
    var lc = D.recipes.findIndex(function (r) { return r[0] === 'lead_chamber'; });
    if (lc < 0) return;
    var main = addNode(lc, 700, 120);
    D.recipes[lc][1].forEach(function (inp, i) {
      if (isFluid(inp[0][0])) return; // пар — с котла, котлы не рецепты: остаётся во «входе»
      var ps = sortRec(producersOfInput(inp)).filter(function (r) { return D.recipes[r][0] !== 'crafting'; });
      if (!ps.length) return;
      var p = nearFree(340, 40), m = addNode(ps[0], p.x, p.y, 0);
      var oi = D.recipes[ps[0]][2].findIndex(function (o) { return accepts(inp, o[0]); });
      if (oi >= 0) addLink(m.id, oi, main.id, i);
    });
    st.sel = main.id; balance(); st.sel = null;
    render(); setTimeout(fit, 30);
  }

  // ---------- старт
  $('q').addEventListener('input', function () { clearTimeout(search.t); search.t = setTimeout(search, 120); });
  $('b-bal').onclick = function () { balance(); render(); };
  $('b-fit').onclick = fit;
  function zoomBy(k) { // кнопки для телефона: колеса нет
    var W = view.clientWidth / 2, H = view.clientHeight / 2, z = Math.min(2, Math.max(0.25, st.zoom * k));
    st.pan.x = W - (W - st.pan.x) * z / st.zoom; st.pan.y = H - (H - st.pan.y) * z / st.zoom; st.zoom = z; applyView(); save();
  }
  $('b-zin').onclick = function () { zoomBy(1.25); };
  $('b-zout').onclick = function () { zoomBy(0.8); };
  $('b-share').onclick = share;
  $('b-ex').onclick = example;
  $('b-clear').onclick = function () { st.nodes = []; st.links = []; st.sel = null; history.replaceState(null, '', location.pathname); render(); };
  var mods = $('mods'); if (mods) mods.remove();
  var lead = el('p', 'dim', '');
  fetch(BASE + 'planner/data.json?v=' + VER).then(function (r) { return r.json(); }).then(function (d) {
    D = d;
    var img = new Image();
    img.src = BASE + 'planner/atlas.webp?v=' + VER;
    document.documentElement.style.setProperty('--atlas', 'url("' + img.src + '")');
    document.documentElement.style.setProperty('--atlas-w', (D.cols * ICS) + 'px');
    prep();
    lead.textContent = T('old').replace('%s', D.v).replace('%s', D.z);
    root.parentNode.insertBefore(lead, root.nextSibling);
    return fromHash();
  }).then(function (o) {
    if (!o) { try { o = JSON.parse(localStorage.getItem('zavod-planner') || 'null'); } catch (e) { o = null; } }
    if (o) load(o);
    render();
    if (!st.nodes.length) $('q').focus();
  }).catch(function (e) { flash('data: ' + e); });
})();
