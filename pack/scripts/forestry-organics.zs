// ====================================================================================
// ORGANICS FORESTRY -> PROMYShLENNOST'
// POChEMU: Forestry - mod pro proizvodstvo organiki, a ego produkty pochti nikuda ne shli.
// TEPER': torf -> koks, vosk i bumaga -> izolyatsiya kabeley, kompost -> biogaz,
//   frukty i myod -> konservy, propolis -> kley, slozhnoe udobrenie -> udobrenie IC2.
// Uzhe rabotaet bez skripta: zhidkotoplivnyy generator tepla IC2 zhzhyot biomassu i bioetanol Forestry.
// ====================================================================================

// --- Torfyanoy koks: bituminoznyy torf v koksovoy pechi Railcraft (vozobnovlyaemyy koks) ---
mods.railcraft.CokeOven.addRecipe(<Forestry:bituminousPeat>, false, false, <Railcraft:fuel.coke>, <liquid:creosote> * 150, 1800);

// --- Bumazhno-voskovaya izolyatsiya (kak u rannikh kabeley) - tol'ko nizkoe napryazhenie ---
// Med' i olovo: golyy kabel' + bumaga + pchelinyy vosk. Zoloto i vysokovol'tnyy - tol'ko rezina.
// KABELI (1.57.190, SPEC A52): med' - tsekh, stalealyuminievyy - magistral', kriogennyy - pozdnyaya igra (precious.zs).
// Olovyannykh i zolotykh net. Izolyatsiya medi: bumaga + pchelinyy vosk -> 1, sherst' -> 4 (opletka), rezina -> 3.
// Magistral': 3 alyuminievykh zhily vokrug stal'nogo serdechnika (derzhit natyazhenie, tok idyot po alyuminiyu) + 2 reziny -> 3.
recipes.remove(<IC2:itemCable>);
recipes.remove(<IC2:itemCable:13>);
recipes.remove(<IC2:itemCable:3>);
recipes.remove(<IC2:itemCable:6>);
recipes.addShapeless(<IC2:itemCable>,     [<IC2:itemCable:1>, <minecraft:paper>, <ore:itemBeeswax>]);
recipes.addShapeless(<IC2:itemCable> * 4, [<IC2:itemCable:1>, <IC2:itemCable:1>, <IC2:itemCable:1>, <IC2:itemCable:1>, <minecraft:wool:*>]);
recipes.addShaped(<IC2:itemCable> * 3, [[<IC2:itemCable:1>, <IC2:itemCable:1>, <IC2:itemCable:1>], [null, <ore:itemRubber>, null]]);
recipes.addShaped(<IC2:itemCable:6> * 3, [[<IC2:itemCable:5>, <IC2:itemCable:5>, <IC2:itemCable:5>], [<ore:itemRubber>, <ore:nuggetSteel>, <ore:itemRubber>]]);
// Zapasy starykh kabeley iz sundukov: olovo - v med', zoloto - v samorodki
recipes.addShapeless(<IC2:itemCable:1>, [<IC2:itemCable:10>]);
recipes.addShapeless(<IC2:itemCable>,   [<IC2:itemCable:13>]);
recipes.addShapeless(<minecraft:gold_nugget> * 2, [<IC2:itemCable:2>]);
recipes.addShapeless(<minecraft:gold_nugget> * 2, [<IC2:itemCable:3>]);
recipes.addShapeless(<minecraft:gold_nugget> * 2, [<IC2:itemCable:4>]);

// --- Konservy: frukty i myod Forestry v zhestyanye banki IC2 (eda dlya shlemov nano/kvant) ---
mods.ic2.Canner.addBottleRecipe(<IC2:itemTinCanFilled> * 2, <IC2:itemTinCan> * 2, <Forestry:fruits:*>);
mods.ic2.Canner.addBottleRecipe(<IC2:itemTinCanFilled> * 4, <IC2:itemTinCan> * 4, <Forestry:honeyedSlice>);
mods.ic2.Canner.addBottleRecipe(<IC2:itemTinCanFilled>,     <IC2:itemTinCan>,     <Forestry:honeyDrop>);

// --- Propolis - pchelinyy kley: vtoroy put' k lipkomu porshnyu (pervyy - lateks, rubber.zs) ---
recipes.addShapeless(<minecraft:sticky_piston>, [<minecraft:piston>, <Forestry:propolis:*>]);

// --- Slozhnoe udobrenie Forestry -> udobrenie IC2 (dlya Crop-Matron) ---
recipes.addShapeless(<IC2:itemFertilizer> * 2, [<Forestry:fertilizerCompound>, <Forestry:fertilizerCompound>]);

// ====================================================================================
// PROMYShLENNAYa ORGANIKA: KUDA DEVAT' UROZhAY
// ====================================================================================
// Metantenk IC2 snyat (1.57.141-142): biogaz - iz biomassy Forestry v khimreaktore (TileReactor).

// --- Getinaks: plata iz bumagi, propitannoy smoloy (kreozot = kamennougol'naya smola) ---
// Tak delali nastoyaschie rannie platy. Vtoroy put' k bazovoy plate Forestry, vygodnee vanil'nogo (2 vmesto 1).
// Bumaga - iz trostnika (rezinovyy trostnik dayot trostnik) ili drevesnoy massy Forestry.
// Zavod 1.57.13: rodnye platy Forestry (3 slitka + 6 redstouna + voda) snyaty - elektronika iz niotkuda.
mods.forestry.Carpenter.removeRecipe(<Forestry:chipsets:0>);
mods.forestry.Carpenter.removeRecipe(<Forestry:chipsets:1>);
mods.forestry.Carpenter.removeRecipe(<Forestry:chipsets:2>);
mods.forestry.Carpenter.removeRecipe(<Forestry:chipsets:3>);
mods.forestry.Carpenter.addRecipe(<Forestry:chipsets> * 2, [
    [<minecraft:paper>, <minecraft:paper>,  <minecraft:paper>],
    [<zavod:solder>,    <IC2:itemCable:1>,  <zavod:solder>],
    [<minecraft:paper>, <minecraft:paper>,  <minecraft:paper>]
], <liquid:creosote> * 250, 40);
// Platy vyshe klassom - tot zhe getinaks, provodniki - golyy provod s voloki po klassu (1.57.13; BYLO: 3 slitka + redstoun):
// mednaya - 3 mednykh provoda; ochischennaya - 2 mednykh + bumazhnyy kondensator; slozhnaya - 2 zolotykh kontakta (samorodki, 1.57.190) + kondensator; bazovaya - 1 mednyy.
mods.forestry.Carpenter.addRecipe(<Forestry:chipsets:1> * 2, [
    [<minecraft:paper>, <IC2:itemCable:1>, <minecraft:paper>],
    [<zavod:solder>,    <IC2:itemCable:1>, <zavod:solder>],
    [<minecraft:paper>, <IC2:itemCable:1>, <minecraft:paper>]
], <liquid:creosote> * 250, 40);
mods.forestry.Carpenter.addRecipe(<Forestry:chipsets:2> * 2, [
    [<minecraft:paper>, <IC2:itemCable:1>,       <minecraft:paper>],
    [<zavod:solder>,    <zavod:capacitor_paper>, <zavod:solder>],
    [<minecraft:paper>, <IC2:itemCable:1>,       <minecraft:paper>]
], <liquid:creosote> * 250, 80);
mods.forestry.Carpenter.addRecipe(<Forestry:chipsets:3> * 2, [
    [<minecraft:paper>, <minecraft:gold_nugget>, <minecraft:paper>],
    [<zavod:solder>,    <zavod:capacitor_paper>, <zavod:solder>],
    [<minecraft:paper>, <minecraft:gold_nugget>, <minecraft:paper>]
], <liquid:creosote> * 250, 80);

// --- Rezina: prorezinennyy kostyum IC2 (zaschita ot radiatsii) - i tak na rezine, eto glavnyy eyo stok v AES ---

// ====================================================================================
// DOBYChA S MONSTROV -> KhIMIYa
// Superfosfat (kak u Lousa v 1842): kostnaya muka + sernaya kislota (sera) + voda -> 4 slozhnykh udobreniya Forestry.
// Gnilaya plot' -> metantenk: 8 shtuk + 1000 mB vody -> 1000 mB biomassy.
// ====================================================================================
// v khimreaktore (TileReactor, 1.57.71): Carpenter <Forestry:fertilizerCompound> * 4

// ====================================================================================
// PEREGONNYY KUB FORESTRY - VYREZAN (1.57.67, global.zs): distillirovannaya voda IC2 - vyparnoy apparat Zavod
//   (voda / morskaya voda + par -> distillyat), dlya parogeneratora i khladagenta reaktora.
// ====================================================================================
// Spirt (A12, 1.56.44) - brozhenie v zakrytoy bochke (suslo: voda + sakhar/zerno/kartoshka -> braga za sutki) i
// peregonka bragi v vyparnom apparate (spirt + barda-mul'cha). Biomassa -> bioetanol v peregonnom kube Forestry - snyat:
// listva i sazhentsy idut v biomassu -> biogaz (khimreaktor Zavod, anaerobnoe sbrazhivanie, vykhod malyy).
mods.forestry.Still.removeRecipe(<liquid:bioethanol>, <liquid:biomass>);
// (samogon EnderIO -> bioetanol: udaleno vmeste s EnderIO)

// ====================================================================================
// LESOKhIMIYa: LISTVA I KhVOYa (list'ya sobirayutsya nozhnitsami)
//   khvoya (listva eli) -> sokovyzhimalka: 8 shtuk -> 100 mB masla (khvoynoe maslo; kak rastitel'noe: olifa, lak, propitka)
//     + 30% mul'chi. Lakom na etom masle pokryvayut stal'nye gil'zy.
//   lyubaya listva -> fermenter Forestry -> biomassa (khvoya brodit khuzhe: smoly meshayut brozheniyu)
//   (uzhe bylo v IC2: 8 list'ev v drobitele -> bioplevely -> biomassa)
// Dyogot' iz beresty = kreozot: beryoza v koksovoy pechi i tak dayot ugol' + smolu.
// ====================================================================================
mods.forestry.Squeezer.addRecipe(<liquid:seedoil> * 100, <Forestry:mulch> % 30, [<minecraft:leaves:1> * 8], 40);
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <minecraft:leaves:0>, <liquid:water>, 100, 1.0);
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <minecraft:leaves:1>, <liquid:water>, 60, 1.0);
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <minecraft:leaves:2>, <liquid:water>, 100, 1.0);
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <minecraft:leaves:3>, <liquid:water>, 100, 1.0);
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <minecraft:leaves2:0>, <liquid:water>, 100, 1.0);
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <minecraft:leaves2:1>, <liquid:water>, 100, 1.0);
// Soloma (A39, 1.57.58) -> biomassa: kak pshenitsa v fermentere Forestry (zerno zhech' ne nado - soloma s tolchei).
mods.forestry.Fermenter.addRecipe(<liquid:biomass>, <zavod:straw>, <liquid:water>, 50, 1.0);
// Sazhentsy -> biomassa (Zavod 1.46): vanil'nye i Forestry brodyat i tak; zdes' - vse ostal'nye po slovaryu
// (kauchukonos IC2, frukty Pam's...). Kak vanil'nyy sazhenets: 250 mB.
for sapling in <ore:treeSapling>.items {
    mods.forestry.Fermenter.addRecipe(<liquid:biomass>, sapling, <liquid:water>, 250, 1.0);
}

// ====================================================================================
// AMMIAChNAYa SELITRA -> UDOBRENIE (Zavod 1.30): glavnoe primenenie selitry - ne vzryvchatka, a pole.
// Selitra (khimreaktor: ammiak + azotnaya) + pesok-napolnitel' -> udobrenie Forestry; + zemlya -> udobrenie IC2.
// ====================================================================================
recipes.addShapeless(<Forestry:fertilizerCompound> * 4, [<zavod:ammonium_nitrate>, <minecraft:sand>, <minecraft:sand>]);
recipes.addShapeless(<IC2:itemFertilizer> * 3, [<zavod:ammonium_nitrate>, <minecraft:dirt>]);

// ====================================================================================
// ZOLA = POTASh (Zavod 1.34): zola rasteniy bogata potashom (karbonat kaliya) - iz neyo veka delali kaliynuyu selitru.
// Mul'cha szhigaetsya v pechi do zoly. Opilki - tol'ko v zol'noy yame, 8 -> 1 (1.57.165: pilorama melet doski 1:1). Zol'niki topok Zavod (tigel', retorta)
// dayut zolu s drov i ugol'nuyu zolu s uglya (1.56.25, sm. potash.zs). Selitra: 750 mB azotnoy + zola v khimreaktore.
// ====================================================================================
furnace.addRecipe(<Forestry:ash>, <Forestry:mulch>);
