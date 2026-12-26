// ====================================================================================
//   ZhIDKOSTNYE TRUBY BUILDCRAFT - TOL'KO V PLOTNIKE FORESTRY, NA RASTITEL'NOM MASLE
// POChEMU: olifa (rastitel'noe maslo) - istoricheskiy gidroupor: ey propityvali
// shvy i soedineniya, chtoby oni derzhali zhidkost'.
// TEPER': 8 trub dlya predmetov + rezinovaya prokladka + 250 mB masla -> 8 zhidkostnykh trub.
// Ruchnoy kraft "truba + germetik" i sam germetik vyrezany.
// ====================================================================================

val seedOil = <liquid:seedoil> * 250;
val rubber  = <ore:itemRubber>;

// Germetik trub bol'she ne nuzhen
recipes.remove(<BuildCraft|Transport:pipeWaterproof>);

// --- Derevyannaya ---
val iWood = <BuildCraft|Transport:item.buildcraftPipe.pipeitemswood>;
val fWood = <BuildCraft|Transport:item.buildcraftPipe.pipefluidswood>;
recipes.remove(fWood);
mods.forestry.Carpenter.addRecipe(fWood * 8, [[iWood, iWood, iWood], [iWood, rubber, iWood], [iWood, iWood, iWood]], seedOil, 10);

// --- Bulyzhnaya ---
val iCobble = <BuildCraft|Transport:item.buildcraftPipe.pipeitemscobblestone>;
val fCobble = <BuildCraft|Transport:item.buildcraftPipe.pipefluidscobblestone>;
recipes.remove(fCobble);
mods.forestry.Carpenter.addRecipe(fCobble * 8, [[iCobble, iCobble, iCobble], [iCobble, rubber, iCobble], [iCobble, iCobble, iCobble]], seedOil, 10);

// --- Kamennaya ---
val iStone = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsstone>;
val fStone = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsstone>;
recipes.remove(fStone);
mods.forestry.Carpenter.addRecipe(fStone * 8, [[iStone, iStone, iStone], [iStone, rubber, iStone], [iStone, iStone, iStone]], seedOil, 10);

// --- Peschanikovaya ---
val iSand = <BuildCraft|Transport:item.buildcraftPipe.pipeitemssandstone>;
val fSand = <BuildCraft|Transport:item.buildcraftPipe.pipefluidssandstone>;
recipes.remove(fSand);
mods.forestry.Carpenter.addRecipe(fSand * 8, [[iSand, iSand, iSand], [iSand, rubber, iSand], [iSand, iSand, iSand]], seedOil, 10);

// --- Kvartsevaya ---
val iQuartz = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsquartz>;
val fQuartz = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsquartz>;
recipes.remove(fQuartz);
mods.forestry.Carpenter.addRecipe(fQuartz * 8, [[iQuartz, iQuartz, iQuartz], [iQuartz, rubber, iQuartz], [iQuartz, iQuartz, iQuartz]], seedOil, 10);

// --- Glinyanaya ---
val iClay = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsclay>;
val fClay = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsclay>;
recipes.remove(fClay);
mods.forestry.Carpenter.addRecipe(fClay * 8, [[iClay, iClay, iClay], [iClay, rubber, iClay], [iClay, iClay, iClay]], seedOil, 10);

// --- Zheleznaya ---
val iIron = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsiron>;
val fIron = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsiron>;
recipes.remove(fIron);
mods.forestry.Carpenter.addRecipe(fIron * 8, [[iIron, iIron, iIron], [iIron, rubber, iIron], [iIron, iIron, iIron]], seedOil, 10);

// --- Zolotaya ---
val iGold = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsgold>;
val fGold = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsgold>;
recipes.remove(fGold);
mods.forestry.Carpenter.addRecipe(fGold * 8, [[iGold, iGold, iGold], [iGold, rubber, iGold], [iGold, iGold, iGold]], seedOil, 10);

// --- Izumrudnaya ---
val iEmerald = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsemerald>;
val fEmerald = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsemerald>;
recipes.remove(fEmerald);
mods.forestry.Carpenter.addRecipe(fEmerald * 8, [[iEmerald, iEmerald, iEmerald], [iEmerald, rubber, iEmerald], [iEmerald, iEmerald, iEmerald]], seedOil, 10);

// --- Almaznaya ---
val iDiamond = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsdiamond>;
val fDiamond = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsdiamond>;
recipes.remove(fDiamond);
mods.forestry.Carpenter.addRecipe(fDiamond * 8, [[iDiamond, iDiamond, iDiamond], [iDiamond, rubber, iDiamond], [iDiamond, iDiamond, iDiamond]], seedOil, 10);

// --- Pustotnaya ---
val iVoid = <BuildCraft|Transport:item.buildcraftPipe.pipeitemsvoid>;
val fVoid = <BuildCraft|Transport:item.buildcraftPipe.pipefluidsvoid>;
recipes.remove(fVoid);
mods.forestry.Carpenter.addRecipe(fVoid * 8, [[iVoid, iVoid, iVoid], [iVoid, rubber, iVoid], [iVoid, iVoid, iVoid]], seedOil, 10);

// ====================================================================================
// DOBYChA, NASOSY, ROBOTY (v kontse fayla: pri nevernom ID upadyot tol'ko etot blok)
// Shakhtnyy bur: BYLO zheleznaya kirka + shesternya - deshyovyy obkhod Advanced Miner. TEPER' koronka s tokarki, motor, stal'.
// Kar'er (Quarry): snyat v 1.56.32 (nizhe). Shakhtnyy bur: stal', koronka.
// Nasos i shlyuz-napolnitel': rezinovye uplotneniya. Robot: stal', prodvinutaya skhema, almaznye chipsety, motor.
// ====================================================================================
val bcCrown    = (<IC2:itemTurningBlanks:279329> | <IC2:itemTurningBlanks:74564>);

recipes.remove(<BuildCraft|Factory:miningWellBlock>);
recipes.addShaped(<BuildCraft|Factory:miningWellBlock>, [
    [<ore:plateSteel>, <ore:gearIron>,        <ore:plateSteel>],
    [<ore:plateSteel>, <IC2:itemRecipePart:1>, <ore:plateSteel>],
    [<ore:plateSteel>, bcCrown,               <ore:plateSteel>]
]);

// Kar'er BC (Quarry) - pod nozh (A6, 1.56.32): kar'er - nash ekskavator (kvadrat po tsentru, sektsii strely).
// Retsept snyat, v NEI skryt; stoyashchie v mire - ubrat' rukami.
recipes.remove(<BuildCraft|Builders:machineBlock>);
mods.nei.NEI.hide(<BuildCraft|Builders:machineBlock>);

// Kinezisnye truby BC i energoperekhodnik - pod nozh (1.57.110): RF v Zavod lokal'nyy - dvizhok (elektricheskiy EU -> RF,
// vnutrennego sgoraniya, chasovoy) vplotnuyu k mashine; muftu v truby BC ne otdaet. Energiyu na rasstoyanie - kabel' IC2.
// Retsepty snyaty (vse tsveta), v NEI skryty; stoyashchie v mire - ubrat' rukami.
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowerwood:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowercobblestone:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowerstone:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowersandstone:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowerquartz:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepoweriron:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowergold:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepowerdiamond:*>);
recipes.remove(<BuildCraft|Transport:item.buildcraftPipe.pipepoweremerald:*>);
recipes.remove(<BuildCraft|Transport:pipePowerAdapter>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowerwood:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowercobblestone:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowerstone:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowersandstone:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowerquartz:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepoweriron:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowergold:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepowerdiamond:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:item.buildcraftPipe.pipepoweremerald:*>);
mods.nei.NEI.hide(<BuildCraft|Transport:pipePowerAdapter>);

recipes.remove(<BuildCraft|Factory:pumpBlock>);
recipes.addShaped(<BuildCraft|Factory:pumpBlock>, [
    [<ore:plateIron>,  <ore:dustRedstone>,           <ore:plateIron>],
    [<ore:itemRubber>, <ore:gearIron>,               <ore:itemRubber>],
    [<BuildCraft|Factory:tankBlock>, <minecraft:bucket>, <BuildCraft|Factory:tankBlock>]
]);

recipes.remove(<BuildCraft|Factory:floodGateBlock>);
recipes.addShaped(<BuildCraft|Factory:floodGateBlock>, [
    [<ore:plateIron>,       <ore:gearIron>,                 <ore:plateIron>],
    [<minecraft:iron_bars>, <BuildCraft|Factory:tankBlock>, <minecraft:iron_bars>],
    [<ore:plateIron>,       <ore:itemRubber>,               <ore:plateIron>]
]);

recipes.remove(<BuildCraft|Robotics:robot>);
recipes.addShaped(<BuildCraft|Robotics:robot>, [
    [<ore:plateSteel>, <IC2:itemPartCircuitAdv>, <ore:plateSteel>],
    [<ore:plateSteel>, <ore:crystalRedstone>,    <ore:plateSteel>],
    [<BuildCraft|Silicon:redstoneChipset:3>, <IC2:itemRecipePart:1>, <BuildCraft|Silicon:redstoneChipset:3>]
]);

// ====================================================================================
// PREDMETNYE TRUBY (1.57.129): listy vmesto slitkov, steklyannaya panel' vmesto bloka, bez almazov i izumrudov
// ====================================================================================
// Tsvetnye truby - ne otdel'nymi retseptami iz okrashennogo stekla (17 tsvetov na kazhduyu trubu toplili NEI), a pokraskoy:
// truba + krasitel' v setke. Zaodno zakryt obkhod: tsvetnaya kvartsevaya delalas' iz blokov adskogo kvartsa.
// removeShaped, a ne remove: razborka zhidkostnoy truby nazad v predmetnuyu ostayotsya.
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemswood:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemscobblestone:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsstone:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemssandstone:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsclay:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsquartz:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsiron:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsgold:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsdiamond:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsemerald:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsobsidian:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemslapis:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsdaizuli:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsemzuli:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsstripes:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsvoid:*>);
recipes.removeShaped(<BuildCraft|Transport:item.buildcraftPipe.pipestructurecobblestone:*>);

// Tsvetnye zhidkostnye: rodnoy retsept na germetike, a germetika net
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidswood:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidscobblestone:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsstone:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidssandstone:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsclay:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsquartz:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsiron:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsgold:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsdiamond:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsemerald:*>);
recipes.removeShapeless(<BuildCraft|Transport:item.buildcraftPipe.pipefluidsvoid:*>);

val bcPane  = <minecraft:glass_pane>;
val bcCoil  = <IC2:itemRecipePart:0>;   // elektromagnit: zaslonka-strelka v trube
val bcMotor = <IC2:itemRecipePart:1>;
val bcCirc  = <IC2:itemPartCircuit>;
val bcRed   = <BuildCraft|Silicon:redstoneChipset:0>;
val bcGold  = <BuildCraft|Silicon:redstoneChipset:2>;
val bcInv   = <zavod:ingot_invar>;

recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemswood> * 8, [[<ore:plankWood>, bcPane, <ore:plankWood>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemscobblestone> * 8, [[<ore:cobblestone>, bcPane, <ore:cobblestone>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsstone> * 8, [[<ore:stone>, bcPane, <ore:stone>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemssandstone> * 8, [[<minecraft:sandstone:*>, bcPane, <minecraft:sandstone:*>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsclay> * 8, [[<minecraft:clay_ball>, bcPane, <minecraft:clay_ball>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsiron> * 8, [[<ore:plateIron>, bcPane, <ore:plateIron>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsgold> * 8, [[<ore:plateGold>, bcPane, <ore:plateGold>]]);
// Almaznaya = sortirovochnaya: strelku perekidyvaet elektromagnit. Almazy vernuli v 1.57.140 (reshenie igroka), kak v BC: 2 na 8 trub
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsdiamond> * 8, [[<ore:gemDiamond>, bcPane, <ore:gemDiamond>], [null, bcCoil, null]]);
// Izumrudnaya = vytyazhnaya s fil'trom: strelka + privod. BYLO: 2 izumruda
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsemerald> * 8, [[<ore:plateSteel>, bcPane, <ore:plateSteel>], [bcCoil, <ore:gearBronze>, bcCoil]]);
// Obsidianovaya = vsasyvayuschaya: rastrub s reshyotkoy i prokladkami. BYLO: 2 obsidiana
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsobsidian> * 8, [[<ore:plateIron>, bcPane, <ore:plateIron>], [<ore:itemRubber>, <minecraft:iron_bars>, <ore:itemRubber>]]);
// Lazuritovaya = markirovochnaya: krasit gruz. BYLO: 2 BLOKA lazurita
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemslapis> * 8, [[<ore:plateTin>, bcPane, <ore:plateTin>], [<ore:dyeRed>, <ore:dyeBlue>, <ore:dyeYellow>]]);
// Daizuli: sortiruet po tsvetu metki. Almaz - kak v BC (1.57.140)
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsdaizuli> * 8, [[<ore:plateTin>, bcPane, <ore:gemDiamond>], [<ore:dyeBlue>, bcCoil, <ore:dyeBlue>]]);
// Emzuli: vytyagivaet po programme i metit
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsemzuli> * 8, [[<ore:plateTin>, bcPane, <ore:plateTin>], [bcCoil, <ore:dyeBlue>, bcCoil]]);
// Polosataya: stavit i lomaet blok na kontse linii. BYLO: 2 zolotye shesterni
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsstripes> * 8, [[<ore:gearIron>, bcPane, <ore:gearIron>], [null, <ore:plateIron>, null]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipeitemsvoid> * 8, [[<ore:dyeBlack>, bcPane, <ore:dustRedstone>]]);
recipes.addShaped(<BuildCraft|Transport:item.buildcraftPipe.pipestructurecobblestone> * 8, [[<ore:cobblestone>, <minecraft:gravel>, <ore:cobblestone>]]);

// ====================================================================================
// MASHINY I INSTRUMENT (1.57.129): rodnye retsepty BC - slitki, obsidian, porshni i almaznye shesterni
// ====================================================================================
// Klyuch kuyut: BYLO kamennaya shesternya
recipes.remove(<BuildCraft|Core:wrenchItem>);
recipes.addShaped(<BuildCraft|Core:wrenchItem>, [[<ore:ingotIron>, null, <ore:ingotIron>], [null, <ore:ingotIron>, null], [null, <ore:craftingToolForgeHammer>, null]]);
// Spisok (List): fil'tr po slovaryu rud dlya almaznoy, izumrudnoy, emzuli i zatvorov. Rodnoy retsept - tol'ko
// sborochnyy stol s lazerom (20000 RF), a sortirovka nuzhna ran'she: retsept BC bez lazerov
recipes.addShaped(<BuildCraft|Core:list:1>, [[<minecraft:paper>, <minecraft:paper>, <minecraft:paper>], [<minecraft:paper>, <ore:dyeGreen>, <minecraft:paper>], [<minecraft:paper>, <minecraft:paper>, <minecraft:paper>]]);
// Almaznaya shesternya: stal'naya s almaznym napyleniem. BYLO: 4 almaza + zolotaya. Est eyo Logistics Pipes
recipes.remove(<BuildCraft|Core:diamondGearItem>);
recipes.addShaped(<BuildCraft|Core:diamondGearItem>, [[null, <ore:dustDiamond>, null], [<ore:dustDiamond>, <ore:gearSteel>, <ore:dustDiamond>], [null, <ore:dustDiamond>, null]]);
// Zhyolob: prosto voronka iz lista
recipes.remove(<BuildCraft|Factory:blockHopper>);
recipes.addShaped(<BuildCraft|Factory:blockHopper>, [[<ore:plateIron>, <ore:chestWood>, <ore:plateIron>], [null, <ore:plateIron>, null]]);
// Avtoverstak: BYLO verstak i 2 kamennye shesterni
recipes.remove(<BuildCraft|Factory:autoWorkbenchBlock>);
recipes.addShaped(<BuildCraft|Factory:autoWorkbenchBlock>, [[<ore:gearBronze>, <minecraft:crafting_table>, <ore:gearBronze>], [<ore:plateIron>, <ore:gearIron>, <ore:plateIron>]]);
// Bufer s fil'trom: elektromagnit vmesto porshnya
recipes.remove(<BuildCraft|Transport:filteredBufferBlock>);
recipes.addShaped(<BuildCraft|Transport:filteredBufferBlock>, [[<ore:plankWood>, <BuildCraft|Transport:item.buildcraftPipe.pipeitemsdiamond>, <ore:plankWood>], [<ore:plankWood>, <ore:chestWood>, <ore:plankWood>], [<ore:plankWood>, bcCoil, <ore:plankWood>]]);
// Kist': derevyannaya shesternya BC vyrezana - kist' bylo ne sobrat'
recipes.removeShaped(<BuildCraft|Core:paintbrush>);
recipes.addShaped(<BuildCraft|Core:paintbrush>, [[null, <minecraft:string>, <minecraft:wool:*>], [null, <ore:stickWood>, <minecraft:string>], [<ore:stickWood>, null, null]]);
recipes.remove(<BuildCraft|Builders:constructionMarkerBlock>);
recipes.addShaped(<BuildCraft|Builders:constructionMarkerBlock>, [[<ore:gearBronze>], [<minecraft:redstone_torch>]]);
// Zapolnitel': motor i stal'nye shesterni. BYLO: krasiteli i zolotye shesterni
recipes.remove(<BuildCraft|Builders:fillerBlock>);
recipes.addShaped(<BuildCraft|Builders:fillerBlock>, [[<ore:plateSteel>, <BuildCraft|Core:markerBlock>, <ore:plateSteel>], [<ore:gearSteel>, bcMotor, <ore:gearSteel>], [<ore:plateSteel>, <ore:chestWood>, <ore:plateSteel>]]);
// Stol arkhitektora: teodolit (linza) nad chertyozhnym stolom
recipes.remove(<BuildCraft|Builders:architectBlock>);
recipes.addShaped(<BuildCraft|Builders:architectBlock>, [[<BuildCraft|Core:markerBlock>, <zavod:lens>, <BuildCraft|Core:markerBlock>], [<ore:plateSteel>, <minecraft:crafting_table>, <ore:plateSteel>], [<ore:plateSteel>, bcCirc, <ore:plateSteel>]]);
// Stroitel': prodvinutaya skhema chitaet chertyozh. BYLO: 2 almaznye shesterni
recipes.remove(<BuildCraft|Builders:builderBlock>);
recipes.addShaped(<BuildCraft|Builders:builderBlock>, [[<ore:plateSteel>, <BuildCraft|Core:markerBlock>, <ore:plateSteel>], [<ore:gearSteel>, <IC2:itemPartCircuitAdv>, <ore:gearSteel>], [bcMotor, <ore:chestWood>, bcMotor]]);
// Elektronnaya biblioteka: skhema i katushka vmesto shesterni
recipes.remove(<BuildCraft|Builders:libraryBlock>);
recipes.addShaped(<BuildCraft|Builders:libraryBlock>, [[<ore:plateIron>, bcCirc, <ore:plateIron>], [<minecraft:bookshelf>, <BuildCraft|Builders:blueprintItem>, <minecraft:bookshelf>], [<ore:plateIron>, bcCoil, <ore:plateIron>]]);

// Lazernye stoly: korpus kak u sborochnogo (global.zs) - invar i skhemy. BYLO: 6 obsidiana
// Prodvinutyy verstak
recipes.remove(<BuildCraft|Silicon:laserTableBlock:1>);
recipes.addShaped(<BuildCraft|Silicon:laserTableBlock:1>, [[bcInv, <minecraft:crafting_table>, bcInv], [bcCirc, bcRed, bcCirc], [bcInv, <ore:chestWood>, bcInv]]);
// Stol integratsii
recipes.remove(<BuildCraft|Silicon:laserTableBlock:2>);
recipes.addShaped(<BuildCraft|Silicon:laserTableBlock:2>, [[bcInv, bcGold, bcInv], [bcCirc, <ore:gearInvar>, bcCirc], [bcInv, bcMotor, bcInv]]);
// Zaryadnyy stol: katushki
recipes.remove(<BuildCraft|Silicon:laserTableBlock:3>);
recipes.addShaped(<BuildCraft|Silicon:laserTableBlock:3>, [[bcInv, bcCoil, bcInv], [bcCirc, bcRed, bcCirc], [bcInv, bcCoil, bcInv]]);
// Programmnyy stol: zapis' luchom cherez linzu. BYLO: izumrud
recipes.remove(<BuildCraft|Silicon:laserTableBlock:4>);
recipes.addShaped(<BuildCraft|Silicon:laserTableBlock:4>, [[bcInv, bcGold, bcInv], [bcCirc, bcRed, bcCirc], [bcInv, <zavod:lens>, bcInv]]);
// Shtampovochnyy stol
recipes.remove(<BuildCraft|Silicon:laserTableBlock:5>);
recipes.addShaped(<BuildCraft|Silicon:laserTableBlock:5>, [[bcInv, <minecraft:crafting_table>, bcInv], [bcCirc, <ore:gearInvar>, bcCirc], [bcInv, bcMotor, bcInv]]);
// Upakovschik: motor vmesto porshnya
recipes.remove(<BuildCraft|Silicon:packagerBlock>);
recipes.addShaped(<BuildCraft|Silicon:packagerBlock>, [[<ore:plateIron>, <minecraft:crafting_table>, <ore:plateIron>], [<ore:gearIron>, bcMotor, <ore:gearIron>], [<ore:plateIron>, <minecraft:paper>, <ore:plateIron>]]);

// Roboty: plata na bakelite, shesterni i motor vmesto zolota, almazov i porshney
// BYLO: 8 bumagi + redstoun
recipes.remove(<BuildCraft|Robotics:redstone_board>);
recipes.addShaped(<BuildCraft|Robotics:redstone_board>, [[<IC2:itemCable:1>, <zavod:solder>, <IC2:itemCable:1>], [null, <zavod:bakelite>, null], [null, bcRed, null]]);
recipes.remove(<BuildCraft|Robotics:zonePlan>);
recipes.addShaped(<BuildCraft|Robotics:zonePlan>, [[<ore:plateIron>, bcCirc, <ore:plateIron>], [bcCoil, <minecraft:map>, bcCoil], [<ore:plateIron>, bcRed, <ore:plateIron>]]);
recipes.remove(<BuildCraft|Robotics:requester>);
recipes.addShaped(<BuildCraft|Robotics:requester>, [[<ore:plateIron>, bcMotor, <ore:plateIron>], [<ore:gearIron>, <ore:chestWood>, <ore:gearIron>], [<ore:plateIron>, bcCirc, <ore:plateIron>]]);
recipes.remove(<BuildCraft|Robotics:robotStation>);
recipes.addShaped(<BuildCraft|Robotics:robotStation>, [[null, bcCoil, null], [<ore:plateIron>, bcGold, <ore:plateIron>]]);
