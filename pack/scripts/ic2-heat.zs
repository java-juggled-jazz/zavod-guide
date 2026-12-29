// ====================================================================================
// TEPLO IC2 (VYREZANO), KONDENSATOR, RITEG, TRANSFORMATORY, PAROGENERATOR AES
// Pravilo materialov teplovoy linii:
//   stal'  - rama i vsyo, chto derzhit davlenie snaruzhi;
//   med'   - teploobmenniki i kondensatory (teploprovodnost');
//   bronza - parovoy trakt vnutri (stoykost' k paru i vode);
//   domennyy kirpich Railcraft - futerovka.
// ====================================================================================

val plateSteel   = <ore:plateSteel>;
val plateIron    = <ore:plateIron>;
val plateBronze  = <ore:plateBronze>;
val denseCopper  = <IC2:itemDensePlates:0>;
val denseLead    = <IC2:itemDensePlates:6>;
val ingotInvar   = <ore:ingotInvar>;
val elSteel      = <zavod:ingot_electrical_steel>;      // elektrotekhnicheskaya stal' (Zavod) = serdechnik transformatora

val machineFrameIC2 = <IC2:blockMachine>;
val circuitIC2   = <IC2:itemPartCircuit>;
val advCircuit   = <IC2:itemPartCircuitAdv>;
val copperCoil   = <IC2:itemRecipePart>;
val reactorChamber = <IC2:blockReactorChamber>;
val tankBC       = <BuildCraft|Factory:tankBlock>;
val pipeSteel    = <zavod:pipe_steel>;

val copperCable  = <IC2:itemCable>;
val hvCable      = <IC2:itemCable:6>;                   // stalealyuminievyy (1.57.190; byl zheleznyy)

// ====================================================================================
// 1. TEPLO IC2 (HU) - VYREZANO tselikom (1.57.190, SPEC A52): chetyre teplogeneratora, teploobmennik, parogenerator, fermenter.
//    Potrebiteley ne ostalos': Stirlingi i marten snyaty ran'she, biogaz - khimreaktor, par - kotly i parogenerator AES,
//    peregretyy par - kotyol vysokogo davleniya Railcraft (zavod.jar, Superheat). V NEI skryty (nei-hide.zs).
//    Teploprovodnik i mednyy kotyol IC2 bol'she nikuda ne idut - tozhe snyaty.
// ====================================================================================
recipes.remove(<IC2:blockHeatGenerator>);
recipes.remove(<IC2:blockHeatGenerator:1>);
recipes.remove(<IC2:blockHeatGenerator:2>);
recipes.remove(<IC2:blockHeatGenerator:3>);
recipes.remove(<IC2:blockMachine2:12>);
recipes.remove(<IC2:blockMachine2:13>);
recipes.remove(<IC2:blockMachine3>);
recipes.remove(<IC2:itemRecipePart:5>);
recipes.remove(<IC2:itemRecipePart:6>);

// RITEG (srazu EU, dlya sputnikov): reaktornaya kamera v svintsovoy zaschite
recipes.remove(<IC2:blockGenerator:6>);
recipes.addShaped(<IC2:blockGenerator:6>, [
    [denseLead,  copperCoil,     denseLead],
    [denseLead,  reactorChamber, denseLead],
    [plateSteel, <zavod:plate_monel>, plateSteel]   // termoelementy med' - monel': ni odnoy dvizhuscheysya detali
]);

// ====================================================================================
// 2. PAROVOY TRAKT
// ====================================================================================
// Kondensator: mednyy trubnyy puchok, stal'naya rama (ventilyatory stavyatsya v ego sloty)
recipes.remove(<IC2:blockMachine2:15>);
recipes.addShaped(<IC2:blockMachine2:15>, [
    [plateSteel,  pipeSteel,     plateSteel],
    [denseCopper, machineFrameIC2, denseCopper],
    [plateSteel,  circuitIC2,      plateSteel]
]);

// ====================================================================================
// 3. STIRLINGI - VYREZANY (B1, 1.56.53): teplo -> EU / kinetika v obkhod para. Ugol' -> EU - tol'ko
//    kotyol -> par -> turbina. Retsepty snyaty, v NEI skryty (nei-hide.zs).
// ====================================================================================
recipes.remove(<IC2:blockGenerator:8>);
recipes.remove(<IC2:blockKineticGenerator:5>);

// ====================================================================================
// 4. DOMENNAYa PECh' IC2 (marten) - VYREZANA (1.57.127): odin blok bez uglevoda obgonyal bessemerovskiy konverter.
//    Stal' - konverter (nachalo - domna Railcraft), staroe zhelezo i stal' - na razborochnyy stol (zavod:strip_table).
//    Retsept snyat, v NEI skryta (nei-hide.zs), config/ic2/blast_furnace.ini pust.
// ====================================================================================
recipes.remove(<IC2:blockMachine3:1>);

// ====================================================================================
// 6. TRANSFORMATORY: obmotki (katushki) na serdechnike iz elektrotekhnicheskoy stali (zhelezo + kremniy)
// Kazhdyy sleduyuschiy - iz predyduschego. BYLO: LV iz dosok, HV s akkumulyatorom vnutri.
// ====================================================================================
recipes.remove(<IC2:blockElectric:3>);
recipes.addShaped(<IC2:blockElectric:3>, [
    [elSteel,    copperCable, elSteel],
    [copperCoil, elSteel,  copperCoil],
    [elSteel,    copperCable, elSteel]
]);
recipes.remove(<IC2:blockElectric:4>);
recipes.addShaped(<IC2:blockElectric:4>, [
    [elSteel,    copperCable,         elSteel],
    [copperCoil, <IC2:blockElectric:3>, copperCoil],
    [elSteel,    copperCable,         elSteel]
]);
// (Zavod 1.49) Farforovyy izolyator: glina + obozhzhyonnyy kremen' (kremnezyom), obzhig v tigel'noy pechi Zavod na kokse (v mode).
// Vysokoe napryazhenie vyvoditsya iz baka cherez farforovye vvody - na HV i EV transformatorakh.

val insulator = <zavod:insulator>;

recipes.remove(<IC2:blockElectric:5>);
recipes.addShaped(<IC2:blockElectric:5>, [
    [insulator,  copperCable,           insulator],
    [copperCoil, <IC2:blockElectric:4>, copperCoil],
    [elSteel,    circuitIC2,          elSteel]
]);
recipes.remove(<IC2:blockElectric:6>);
recipes.addShaped(<IC2:blockElectric:6>, [
    [insulator,  hvCable,             insulator],
    [copperCoil, <IC2:blockElectric:5>, copperCoil],
    [elSteel,    advCircuit,          elSteel]
]);

// 7. (BYLO: teleporter IC2 - vyrezan v ic2-machines.zs; myortvyy retsept zdes' ubran)

// ====================================================================================
// PAROGENERATOR AES (Zavod 1.30): goryachiy khladagent zhidkostnogo reaktora IC2 -> par Railcraft (vtoroy kontur).
// Trubchatyy teploobmennik: mednye plotnye plastiny v stal'nom korpuse, vkhod-vykhod - stal'nye truby Zavod (1.57.7).
// ====================================================================================
recipes.addShaped(<zavod:steam_generator>, [
    [plateSteel, denseCopper, plateSteel],
    [pipeSteel, tankBC,   pipeSteel],
    [plateSteel, denseCopper, plateSteel]
]);
