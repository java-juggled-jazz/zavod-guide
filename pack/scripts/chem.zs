// ====================================================================================
// KhIMTsEKh: SOL', RTUT', SKIPIDAR, PRIPOY, GREMUChAYa RTUT'
// Kisloty - zhidkosti moda Zavod: svintsovaya kamera, retorta, reaktory, kontaktnyy apparat (zavod-machines.zs):
//   voda + sera -> sernaya; sernaya + selitra -> azotnaya; sernaya + sol' -> solyanaya;
//   solyanaya + selitra -> tsarskaya vodka; sernaya + mednaya pyl' -> rastvor kuporosa.
// Gonyatsya po trubam, khranyatsya v bakakh, nalivayutsya v yacheyki IC2 i kapsuly Forestry.
// ====================================================================================

// Sol': vyparivanie rassola - promyvka morskogo peska (rudomoyka IC2), pesok vozvrashchaetsya
<ore:dustSalt>.add(<zavod:salt>);
<ore:foodSalt>.add(<zavod:salt>);
<ore:itemSalt>.add(<zavod:salt>);
// Sol' - tol'ko iz morskoy vody v solevarne (zavod-machines.zs). Retsept "pesok -> sol'" v rudopromyvke udalyon.

// Rtut': obzhig kinovari (HgS -> Hg + SO2) v kirpichnoy retorte Zavod. Kinovar' - pobochka krasnoy rudy v rudnoy tolchee.
// B1 chat 3: kinovar' Zavod (tolcheya - pobochka krasnoy rudy) obzhigayut v kirpichnoy retorte -> rtut' (bez kisloty, v mode).

// Amal'gamatsiya zolota: 3 droblyonoy zolotoy rudy + 50 mB rtuti -> 4 zolotoy pyli (rtut' vozvrashchaetsya otgonkoy, ubyl' - 50 mB)
// v khimreaktore (TileReactor, 1.57.71): Carpenter <IC2:itemDust:4> * 4

// Zhivitsa (smola IC2) -> skipidar + kanifol': peregonka - v khimreaktore Zavod (Zavod 1.56.8; bylo v transpozere TE)

// Pripoy: olovo + svinets (POS-40) + kanifol' (flyus) -> 4. Idyot v lampovye i prodvinutye skhemy vmesto chistogo olova.
recipes.addShapeless(<zavod:solder> * 4, [<ore:ingotTin>, <ore:ingotLead>, <zavod:rosin>]);

// Pustaya kapsula IC2 vruchnuyu (Zavod 1.56.7): olovyannaya plastina svorachivaetsya molotom, shov i dno - na pripoy
// (germetichnost'). 1 kapsula - dorozhe stanka: metalloformovshchik vydavlivaet iz plastiny 3 besshovnye kapsuly.
recipes.addShapeless(<IC2:itemCellEmpty>, [<ore:plateTin>, <zavod:solder>, <ore:craftingToolForgeHammer>]);

// Mednyy kuporos: kristallizatsiya iz rastvora na nitkakh (plotnik): nitka + 1000 mB rastvora -> 4 kristalla
// v khimreaktore (TileReactor, 1.57.71): Carpenter <zavod:copper_vitriol> * 4

// Weed-EX IC2 (1.57.121): mednym kuporosom s 1890-kh travili sornyaki v khlebakh. Kristall + kapsula vody; bylo - krasnaya pyl' + yad.
recipes.remove(<IC2:itemWeedEx>);
recipes.addShapeless(<IC2:itemWeedEx>, [<zavod:copper_vitriol>, <IC2:itemCellEmpty:1>]);

// Gremuchaya rtut' - v khimreaktore (TileReactor, 1.57.122): 250 rtuti + 500 azotnoy -> 16, bez para. Byla v plotnike na selitre s seroy.
// Kapsyul': mednaya plastina + gremuchaya rtut' -> 16.
recipes.addShapeless(<zavod:primer> * 16, [<ore:plateCopper>, <zavod:mercury_fulminate>]);

// Kamennaya sol' (galit, blok zavod:rock_salt): plasty evaporitov v kamne na glubine 16-45, primerno 1 chank iz 10.
// Drobim v povarennuyu: drobilka IC2 - 2 soli, rukami kuznechnym molotom - 1.
// Solevarnya ostayotsya: na beregu sol' iz morya, vdali ot morya - iz shakhty.
mods.ic2.Macerator.addRecipe(<zavod:salt> * 2, <zavod:rock_salt>);

recipes.addShapeless(<zavod:salt>, [<zavod:rock_salt>, <ore:craftingToolForgeHammer>]);

// ====================================================================================
// ALYuMINIY (Zavod 1.41): boksit (laterity, karst) ili glina -> sul'fat alyuminiya -> ammiak -> glinozyom -> elektroliz.
// Elektrolizyor Kholla-Eru: stal'naya vanna s ugol'noy futerovkoy (koksovye bloki), mednye shiny (plotnaya med'),
// vysokovol'tnyy transformator IC2 (tok ogromnyy), kotyol - vanna rasplava.
// ====================================================================================
recipes.addShaped(<zavod:aluminum_cell>, [
    [<ore:plateSteel>,      <IC2:blockElectric:5>, <ore:plateSteel>],
    [<Railcraft:cube:0>,    <minecraft:cauldron>,  <Railcraft:cube:0>],
    [<IC2:itemDensePlates:0>, <Railcraft:cube:0>,  <IC2:itemDensePlates:0>]
]);
// Boksit v pechi ne plavitsya: alyuminiy - tol'ko cherez khimiyu i tok.

// ====================================================================================
// SKVAZhINA FRASHA (Zavod 1.43): tri truby odna v drugoy - par vniz, vozdukh, zhidkaya sera vverkh.
// Bol'shaya, srednyaya i malaya stal'nye truby, stal'naya obvyazka. Plavit samorodnuyu seru parom pod soboy.
// ====================================================================================
recipes.addShaped(<zavod:frasch_well>, [
    [<ore:plateSteel>, <zavod:pipe_steel_large>,  <ore:plateSteel>],
    [<ore:plateSteel>, <zavod:pipe_steel_medium>, <ore:plateSteel>],
    [<ore:plateSteel>, <zavod:pipe_steel>,        <ore:plateSteel>]
]);
// Kholodil'nik sery (1.57.115): verkhniy blok skvazhiny Frasha - mednye ryobra vokrug truby, zhidkaya sera zastyvaet
recipes.addShaped(<zavod:frasch_cooler>, [
    [<ore:plateSteel>,  <ore:plateCopper>,  <ore:plateSteel>],
    [<ore:plateCopper>, <zavod:pipe_steel>, <ore:plateCopper>],
    [<ore:plateSteel>,  <ore:plateCopper>,  <ore:plateSteel>]
]);

// Vozdukhorazdelitel'naya ustanovka Linde (Zavod 1.55): kompressor (stal'nye shesterni, ot vala), mednyy protivotochnyy
// teploobmennik (plotnaya mednaya plastina + mednye plastiny), rektifikatsionnaya kolonna (bak BC), korpus mashiny IC2.
// Voda (okhlazhdenie kompressora) -> azot v bak; kislorod kopitsya (potrebitel' - raketa, B6).
recipes.addShaped(<zavod:air_separator>, [
    [<ore:plateSteel>,  <IC2:itemDensePlates:0>,         <ore:plateSteel>],
    [<ore:plateCopper>, <BuildCraft|Factory:tankBlock>,  <ore:plateCopper>],
    [<ore:gearSteel>,   <IC2:blockMachine>,              <ore:gearSteel>]
]);
// Ustanovka Linde - mnogoblok (1.57.89): kolonna 2x2x4 (uzel + 15 blokov shuby) + yashchiki teploobmennika 1x2x2 po bokam (8).
// Shuba - emal' po stali poverkh shlakovaty, mednyy flanets; yashchik - derevyannyy korob na shlakovate, vnutri mednye zmeeviki.
recipes.addShaped(<zavod:air_separator_shell> * 4, [
    [<ore:plateSteel>,  <zavod:slag_wool>,  <ore:plateSteel>],
    [<zavod:slag_wool>, <ore:plateCopper>,  <zavod:slag_wool>],
    [<ore:plateSteel>,  <zavod:slag_wool>,  <ore:plateSteel>]
]);
recipes.addShaped(<zavod:air_separator_exchanger> * 2, [
    [<ore:plankWood>,   <zavod:slag_wool>,  <ore:plankWood>],
    [<ore:plateCopper>, <ore:plateCopper>,  <ore:plateCopper>],
    [<ore:plankWood>,   <zavod:slag_wool>,  <ore:plankWood>]
]);

// ====================================================================================
// SKIPIDAR (Zavod 1.56.12): kamfora -> tselluloid, kraska, voskovaya propitka. Lak - sm. electronics.zs (dubli na skipidare).
// Kamfora - khimreaktor Zavod: 500 mB skipidara + 100 mB azotnoy kisloty + par -> 2 kamfory.
// ====================================================================================
// Tsellyuloidnaya fotoplyonka (Khayatt 1870, Istmen 1889): nitrotsellyuloza + kamfora na spirtu, svetochuvstvitel'nyy sloy - serebro
mods.forestry.Carpenter.addRecipe(<zavod:celluloid_film> * 4, [
    [<zavod:nitrocellulose>, <zavod:camphor>,  <zavod:nitrocellulose>],
    [null,                   <ore:dustSilver>, null]
], <liquid:bioethanol> * 250, 60);
// Zhyoltaya kraska: svintsovyy kron (khromat svintsa) na skipidare
mods.forestry.Carpenter.addRecipe(<zavod:paint_yellow> * 4, [
    [<ore:dustLead>, <ore:dyeYellow>]
], <liquid:turpentine> * 100, 40);
// Voshchyonaya parusina (sherst' + vosk na skipidare) - v parovom avtoklave (TileAutoclave, 1.57.39); u plotnika snyata
// Tkanye ryukzaki Forestry: vmesto almaza - voshchyonaya parusina (nepromokaemyy klapan)
mods.forestry.Carpenter.removeRecipe(<Forestry:minerBagT2>);
recipes.addShaped(<Forestry:minerBagT2>, [[<Forestry:craftingMaterial:3>, <zavod:waxed_canvas>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:minerBag>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>]]);
mods.forestry.Carpenter.removeRecipe(<Forestry:diggerBagT2>);
recipes.addShaped(<Forestry:diggerBagT2>, [[<Forestry:craftingMaterial:3>, <zavod:waxed_canvas>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:diggerBag>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>]]);
mods.forestry.Carpenter.removeRecipe(<Forestry:foresterBagT2>);
recipes.addShaped(<Forestry:foresterBagT2>, [[<Forestry:craftingMaterial:3>, <zavod:waxed_canvas>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:foresterBag>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>]]);
mods.forestry.Carpenter.removeRecipe(<Forestry:hunterBagT2>);
recipes.addShaped(<Forestry:hunterBagT2>, [[<Forestry:craftingMaterial:3>, <zavod:waxed_canvas>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:hunterBag>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>]]);
mods.forestry.Carpenter.removeRecipe(<Forestry:adventurerBagT2>);
recipes.addShaped(<Forestry:adventurerBagT2>, [[<Forestry:craftingMaterial:3>, <zavod:waxed_canvas>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:adventurerBag>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>]]);
mods.forestry.Carpenter.removeRecipe(<Forestry:builderBagT2>);
recipes.addShaped(<Forestry:builderBagT2>, [[<Forestry:craftingMaterial:3>, <zavod:waxed_canvas>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:builderBag>, <Forestry:craftingMaterial:3>], [<Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>, <Forestry:craftingMaterial:3>]]);

// --- Zavod 1.56.37 (A8): pustaya kapsula IC2 - na prokatnom stane (vruchnuyu - molotom, kak bylo) ---
mods.railcraft.Rolling.addShaped(<IC2:itemCellEmpty>, [[<ore:plateTin>, <zavod:solder>]]);

// --- Zavod 1.57.137 (A51): sinteticheskie krasiteli - khimreaktor, retorta, avtoklav (zavod-machines). ---
// Indigo - svoy siniy (slovar' dyeBlue): krashenie shersti/stekla/gliny - cherez slovar' Forge; smesi - zdes'.
recipes.addShapeless(<minecraft:dye:5> * 2, [<zavod:indigo>, <ore:dyeRed>]);    // fioletovyy
recipes.addShapeless(<minecraft:dye:12> * 2, [<zavod:indigo>, <ore:dyeWhite>]); // goluboy
recipes.addShapeless(<minecraft:dye:6> * 2, [<zavod:indigo>, <ore:dyeGreen>]);  // biryuzovyy
