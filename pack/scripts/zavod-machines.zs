// ====================================================================================
// MAShINY ZAVODA (mod Zavod 1.1.0): parovye i ognevye, bez okna.
// Upravlenie: predmety - pravym klikom ili voronkami/trubami s lyuboy storony; zhidkosti - trubami ili
// vyodrami/kapsulami/yacheykami. Pustaya ruka - sostoyanie v chat, Shift + pustaya ruka - zabrat' produktsiyu.
//   Svintsovaya kamera:  sera + 500 mB para -> 400 mB sernoy (selitra-katalizator, 1 na 8 partiy)
//   Kirpichnaya retorta: na ogne, selitra/sol' + 500 mB sernoy -> 500 mB azotnoy/solyanoy
//   Solevarnya:          u morya, 1000 mB vody + ogon' ili 250 mB para -> 1 sol'
//   Parovoy molot:       slitok + 100 mB para -> plastina
//   Patronnyy press:     matritsa kalibra, 100 mB para, 4 patrona za partiyu; porokha vchetvero men'she, chem v verstake
//   Khimicheskiy reaktor: dve zhidkosti na vkhod (nitruyuschaya smes', tsarskaya vodka, toluol, TNT,
//                         vodorod iz kapsul ili vodyanogo gaza, azot iz generatornogo gaza (koks), ammiak, selitra)
//   Parovoy avtoklav:    vulkanizatsiya (edinstvennaya v sborke), faktis, propitka shpal kreozotom, sterilizatsiya bintov
//   Kontaktnyy apparat:  sera + voda -> sernaya, platina-katalizator; vchetvero bystree svintsovoy kamery
//   Reaktor vysokogo davleniya: vsyo, chto parovoy reaktor, vtroe bystree + azotnaya po Ostval'du (ammiak + platina)
// ====================================================================================
val brickB   = <minecraft:brick_block>;
val plLead   = <ore:plateLead>;
val plIron   = <ore:plateIron>;
val plBronze = <ore:plateBronze>;
val plSteel  = <ore:plateSteel>;
val gBronze  = <ore:gearBronze>;
val hammer   = <ore:craftingToolForgeHammer>;
// Futerovka kislotnoy apparatury: svinets ILI bakelit (fenoplastovaya futerovka, Haveg, 1920-e; Zavod 1.57.13).
val lining   = <ore:plateLead> | <zavod:bakelite>;

// Svintsovaya kamera (A45): kirpichnaya topka pod seru i selitru + 2 svarennye svintsovye sektsii; sliv i vykhlop - bronzovye truby.
recipes.addShaped(<zavod:lead_chamber>, [
    [brickB, plIron,              brickB],
    [brickB, <minecraft:furnace>, brickB],
    [brickB, brickB,              brickB]
]);
recipes.addShaped(<zavod:lead_section> * 2, [
    [plLead, plLead, plLead],
    [plLead, null,   plLead],
    [plLead, plLead, plLead]
]);

// Kirpichnaya retorta: steklyannaya retorta s zheleznym gorlom v kirpichnoy pechi
recipes.addShaped(<zavod:retort>, [
    [brickB, plIron,            brickB],
    [brickB, <ore:blockGlass>,  brickB],
    [brickB, <minecraft:furnace>, brickB]
]);

// Solevarnya: zheleznyy protiven' nad kirpichnoy topkoy
recipes.addShaped(<zavod:salt_pan>, [
    [plIron, plIron,              plIron],
    [brickB, <minecraft:furnace>, brickB]
]);

// Parovoy molot: bronzovaya stanina i tsilindr, stal'naya baba, nakoval'nya
recipes.addShaped(<zavod:steam_hammer>, [
    [plBronze,                <minecraft:piston>, plBronze],
    [<Railcraft:part.gear:3>, <ore:blockSteel>,   <Railcraft:part.gear:3>],
    [plBronze,                <minecraft:anvil>,  plBronze]
]);

// Silovoy agregat (A23): verkhniy etazh parovogo molota i tolchei - kozhukh s lyukom, bronzovyy sal'nik snizu.
// Par i shkiv podklyuchayutsya k nemu; bez nego molot i tolcheya stoyat.
recipes.addShaped(<zavod:drive_head>, [
    [plIron, plIron,   plIron],
    [plIron, gBronze,  plBronze],
    [plIron, plBronze, plIron]
]);

// Patronnyy press: bronzovaya stanina, stal'nye puansony
recipes.addShaped(<zavod:cartridge_press>, [
    [plBronze, <minecraft:piston>,      plBronze],
    [gBronze,  plSteel,                 gBronze],
    [plBronze, <Railcraft:part.gear:3>, plBronze]
]);

// Reaktsionnyy kotyol (A54): bronzovyy kotyol s parovoy rubashkoy i meshalkoy na valu; varit partiyu, a ne gonit potok.
// Verkh - sushchestvuyushchiy silovoy agregat (drive_head): par i remen' - tol'ko v nego.
recipes.addShaped(<zavod:reaction_vessel>, [
    [plBronze, <zavod:shaft>,        plBronze],
    [plBronze, <minecraft:cauldron>, plBronze],
    [plBronze, gBronze,              plBronze]
]);

// Khimicheskiy reaktor: kislotostoykaya svintsovaya futerovka, zheleznyy korpus, smotrovoe steklo,
// meshalka (porshen'), kotyol s parovoy rubashkoy. Bez bronzy i stali - dostupen v parovuyu epokhu.
recipes.addShaped(<zavod:chem_reactor>, [
    [lining,            <ore:blockGlass>,     lining],
    [<IC2:itemRubber>,  <minecraft:cauldron>, <IC2:itemRubber>],   // rezinovye uplotniteli lyukov i smotrovogo stekla (ebonit derzhit kisloty)
    [plIron,            <zavod:shaft>,        plIron]      // meshalka na valu (BYLO: porshen')
]);

// Smesitel' (A7, 1.56.33): futerovannaya bochka (svinets), meshalka na valu ot shkiva. Chistoe smeshenie bez nagreva:
// nitruyushchaya smes', tsarskaya vodka, antifriz IC2 (pereekhali iz khimreaktora).
recipes.addShaped(<zavod:mixer>, [
    [null,              <zavod:pulley>,       null],
    [lining,            <zavod:shaft>,        lining],
    [null,              <zavod:barrel_lined>, null]
]);

// Parovoy avtoklav: klyopanyy zheleznyy sosud ot kotla Railcraft, klapan i zheleznaya dver'-lyuk.
recipes.addShaped(<zavod:autoclave>, [
    [plIron, <Railcraft:machine.beta:2>, plIron],
    [plIron, <Railcraft:machine.beta:3>, plIron],
    [plIron, <minecraft:iron_door>,      plIron]
]);

// A24: korpusa lezhachikh sosudov 2x2x3 (uzel - sama mashina + 11 korpusov). Bez sosuda reaktory i avtoklav stoyat;
// sosud gonit do 4 receptov razom. Khimreaktor - osvintsovannoe zhelezo na rezinovykh uplotnitelyakh (kisloty),
// avtoklav - klyopanoe zhelezo kotla, reaktor VD - legirovannaya stal' s obmurovkoy iz shlakovaty.
recipes.addShaped(<zavod:chem_reactor_shell> * 4, [
    [plIron, lining,           plIron],
    [lining, <IC2:itemRubber>, lining],
    [plIron, lining,           plIron]
]);
recipes.addShaped(<zavod:autoclave_shell> * 4, [
    [plIron, plIron, plIron],
    [plIron, hammer, plIron],
    [plIron, plIron, plIron]
]);
// Gazovaya pech' (1.57.9): obychnaya pech' na gaze (kosovyy, drevesnyy, neftyanoy, biogaz) - uzel + 11 korpusov, do 4 predmetov za partiyu.
// Uzel - pech' s bronzovoy gazovoy liniey k gorelke; korpus - kirpichnaya kladka v zheleznykh styazhkakh.
recipes.addShaped(<zavod:gas_furnace>, [
    [brickB, <zavod:pipe_bronze>, brickB],
    [plIron, <minecraft:furnace>, plIron],
    [brickB, plIron,              brickB]
]);
recipes.addShaped(<zavod:gas_furnace_shell> * 4, [
    [brickB, plIron, brickB],
    [plIron, brickB, plIron],
    [brickB, plIron, brickB]
]);
// A66 shag 3 (chisla prinyal igrok): obechayka iz medno-nikelevoy stali, ryobra zhostkosti - dvutavry, futerovka - monel',
// uplotnenie styka - myagkaya med', obmurovka - shlakovata. Na sosud 6 kraftov (12 korpusov, nuzhno 11).
recipes.addShaped(<zavod:hp_reactor_shell> * 2, [
    [<zavod:ibeam>,             <zavod:plate_alloy_steel>, <zavod:ibeam>],
    [<zavod:plate_alloy_steel>, <zavod:plate_monel>,       <zavod:plate_alloy_steel>],
    [<ore:plateCopper>,         <zavod:plate_alloy_steel>, <zavod:slag_wool>]
]);

// Kontaktnyy apparat (1.57.51): uzel stoyachey kolonny 2x2x3 + 11 emalirovannykh korpusov, do 4 partiy razom; bez kolonny stoit.
// Korpus - stal'noy list pod kislotoupornoy emal'yu (steklo, vplavlennoe v stal'), obmurovka iz shlakovaty.
recipes.addShaped(<zavod:contact_apparatus_shell> * 4, [
    [plSteel,                <minecraft:glass_pane>, plSteel],
    [<minecraft:glass_pane>, <zavod:slag_wool>,      <minecraft:glass_pane>],
    [plSteel,                <minecraft:glass_pane>, plSteel]
]);

// Kontaktnyy apparat: kolonna s monelevoy (kislotostoykoy) futerovkoy, platinovyy sloy, teploobmennik, vozdukhoduvka, obmurovka iz vaty.
// Zavod 1.40: slozhnaya tekhnika - tol'ko po izuchennomu chertezhu (A66, zavod.Know): v setke chertezha net
recipes.addShaped(<zavod:contact_apparatus>, [[<zavod:plate_monel>, <ore:nuggetPlatinum>, <zavod:plate_monel>], [<BuildCraft|Factory:tankBlock>, <IC2:itemDensePlates:0>, <BuildCraft|Factory:tankBlock>], [<zavod:slag_wool>, <minecraft:piston>, <zavod:slag_wool>]]);

// Reaktor vysokogo davleniya: korpus iz medno-nikelevoy stali (davlenie), monelevaya futerovka (kisloty), bak kotla vysokogo davleniya, platinovaya setka, mednoe uplotnenie, vata.
// Zavod 1.40: slozhnaya tekhnika - tol'ko po izuchennomu chertezhu (A66, zavod.Know): v setke chertezha net
recipes.addShaped(<zavod:hp_reactor>, [[<zavod:plate_monel>, <ore:nuggetPlatinum>, <zavod:plate_monel>], [<zavod:block_alloy_steel>, <zavod:chem_reactor>, <zavod:block_alloy_steel>], [<ore:plateCopper>, <Railcraft:machine.beta:4>, <zavod:slag_wool>]]);

// Veretino: palka + dereviannoe pryaslo (polublok). Sherst' pryadut rukami, drobilki ne nuzhny.
recipes.addShapeless(<zavod:spindle>, [<ore:stickWood>, <ore:slabWood>]);
recipes.addShapeless(<minecraft:string> * 3, [<minecraft:wool:*>, <zavod:spindle>.anyDamage().transformDamage()]);

// Matritsy: 2 stali pod molotom, obrazets patrona - kalibr-shablon, vozvrashchaetsya (1.57.45: ran'she s'edalsya - lishniy ruchnoy patron s poteryami)
// A54: tabletochnaya matritsa, shpric i pustaya ampula (aptechnoe delo). A66: matritsa i shpric - po izuchennomu chertezhu farmatsii (zavod.Know)
recipes.addShapeless(<zavod:die_tablet>,       [<ore:ingotSteel>, <ore:ingotSteel>, hammer]);
recipes.addShaped(<zavod:syringe> * 1, [
    [null,            <ore:paneGlass>, null],
    [<ore:paneGlass>, <ore:plateSteel>, <ore:paneGlass>],
    [null,            <ore:nuggetSteel>, null]
]);
// A54: aptechnyy podsumok - 5 slotov pod shpricy, ampuly, tabletki i binty (kozha, nitki, bint - belyy krest)
recipes.addShaped(<zavod:pouch>, [[<minecraft:string>, <minecraft:leather>, <minecraft:string>], [<minecraft:leather>, <zavod:bandage>, <minecraft:leather>]]);
recipes.addShaped(<zavod:ampoule> * 4, [
    [null,            <ore:paneGlass>, null],
    [<ore:paneGlass>, null,            <ore:paneGlass>],
    [null,            <ore:paneGlass>, null]
]);

recipes.addShapeless(<zavod:die_pistol>,       [<ore:ingotSteel>, <ore:ingotSteel>, hammer, <zavod:cartridge_pistol>.reuse()]);
recipes.addShapeless(<zavod:die_rifle>,        [<ore:ingotSteel>, <ore:ingotSteel>, hammer, <zavod:cartridge_rifle>.reuse()]);
recipes.addShapeless(<zavod:die_intermediate>, [<ore:ingotSteel>, <ore:ingotSteel>, hammer, <zavod:cartridge_intermediate>.reuse()]);
recipes.addShapeless(<zavod:die_shotgun>,      [<ore:ingotSteel>, <ore:ingotSteel>, hammer, <zavod:shell_shotgun>.reuse()]);

// ------------------------------------------------------------------------------------
// Separatsiya dymnogo porokha (utilizatsiya trofeynogo porokha s kriperov):
// goryachaya voda vymyvaet selitru, sera ostayotsya v osadke, ugol' teryaetsya.
// Rudopromyvka IC2: 2 porokha + 1000 mB vody -> 3 selitry + 1 sera (v porokhe bylo 4 selitry i 2 sery).
// ------------------------------------------------------------------------------------
mods.ic2.OreWasher.addRecipe([<Railcraft:dust:2> * 3, <IC2:itemDust:13>], <minecraft:gunpowder> * 2, 1000);

// ====================================================================================
// SELITRYaNITsA (Zavod 1.35): rannyaya selitra bez kislot i para. Navesa iz polubrevenchatykh plit, doshchatyy ramnyy
// yashchik, zemlyanaya kucha na glinyanom podu (glina - chtoby ne ukhodil rassol).
// ====================================================================================
recipes.addShaped(<zavod:saltpeter_bed>, [
    [<ore:slabWood>,  <ore:slabWood>,   <ore:slabWood>],
    [<ore:plankWood>, <minecraft:dirt>, <ore:plankWood>],
    [<ore:plankWood>, <minecraft:clay>, <ore:plankWood>]
]);

// ====================================================================================
// ZOL'NAYa YaMA (Zavod 1.57.58, A39): butovaya yama - zhgut solomu, listvu, sazhentsy, myakinu radi zoly (teplo ne berut).
// Rvanyy kamen' na glinyanom rastvore, glinyanyy pod.
// ====================================================================================
recipes.addShaped(<zavod:ash_pit>, [
    [<minecraft:cobblestone>, null,                   <minecraft:cobblestone>],
    [<minecraft:cobblestone>, null,                   <minecraft:cobblestone>],
    [<minecraft:cobblestone>, <minecraft:clay_ball>,  <minecraft:cobblestone>]
]);

// ====================================================================================
// KONSTRUKTORSKOE BYURO (Zavod 1.37): chertyozh svoimi silami - obraztsy sgorayut na ispytaniyakh, bumaga, chernila, sutki.
// Chertyozhnaya doska (doski + bumaga), arkhiv (knizhnye polki), verstak, tsirkul' (kompas), stal'naya rama ispytatel'nogo stenda.
// ====================================================================================
recipes.addShaped(<zavod:bureau>, [
    [<ore:plankWood>,      <minecraft:paper>,          <ore:plankWood>],
    [<minecraft:bookshelf>, <minecraft:crafting_table>, <minecraft:bookshelf>],
    [<ore:plateSteel>,     <minecraft:compass>,        <ore:plateSteel>]
]);

// ====================================================================================
// NABOR GEOLOGA: marshrutnaya razvedka - molotok (golovka iz bronzy ILI zheleza + palka), lupa (steklo),
// plastinka dlya cherty (kirpich = obozhzhyonnaya glina), sumka dlya obraztsov (kozha), polevoy dnevnik (bumaga).
// Bez redstouna (1.56.89; ran'she kompas + 3 zheleza). Bronza - medno-olovyannyy vek, do zheleza.
// Klik po kamnyu - proba kuba 25 blokov: skol'ko kakoy rudy (sledy/bedno/sredne/bogato) i priznaki nefti, bez
// koordinat i napravleniya (Zavod 1.56.35, A11 - kak v TFC). 64 proby.
// ====================================================================================
recipes.addShapeless(<zavod:geo_kit>, [(<ore:ingotBronze> | <ore:ingotIron>), <ore:stickWood>,
    <minecraft:glass_pane>, <minecraft:brick>, <minecraft:leather>, <minecraft:paper>]);

// A19 (1.56.79): Spravochnik inzhenera - podskazki mashin vmesto chata (novichku vydayotsya sam pri pervom vkhode)
recipes.addShapeless(<zavod:handbook>, [<minecraft:book>, <minecraft:paper>]);

// 1.57.166: Vantuz - klik po mashine Zavod oporozhnyaet vse eyo baki (zhidkost' propadaet). Rezina IC2 + palka
recipes.addShaped(<zavod:plunger>, [[<ore:itemRubber>], [<ore:stickWood>]]);

// A28: Proekt postroyki - snimok uzla iz mira ili fayla .schematic, stavitsya tselikom za materialy iz inventarya
// (mashiny - s nastroykami, bez soderzhimogo). Mnogorazovyy. Epokha 1.
recipes.addShapeless(<zavod:build_plan>, [<minecraft:paper>, <minecraft:paper>, <minecraft:paper>, <ore:dyeBlack>]);
