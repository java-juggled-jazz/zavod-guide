// ====================================================================================
// SPUTNIKI (Zavod 1.53-1.54): sobirayutsya na Zemle, vyvodyatsya odnorazovoy raketoy-nositelem so startovoy
// ploschadki (kak R-7, Juno, Thor), sluzhat srok i skhodyat s orbity. Raketa - nizhe (B1 chat 4: bez Galacticraft).
// Shina: solnechnye paneli IC2 (po chertezhu), alyuminievaya rama, prodvinutaya skhema, antenna (zoloto).
// 1.56.77: shina - tol'ko po chertezhu shassi (odin na vse tipy; byuro ili nakhodka; izuchaetsya, A66).
// 1.57.91 (reshenie igroka): pitanie - tol'ko solnechnye paneli; energokristall iz shiny snyat (na ego meste - alyuminievaya plastina).
// ====================================================================================
val plAlS     = <ore:plateAluminum>;
val solarS    = <IC2:blockGenerator:3>;
val advS      = <IC2:itemPartCircuitAdv>;
val circS     = <IC2:itemPartCircuit>;
val goldWire  = <minecraft:gold_nugget>;   // zolotye kontakty (1.57.190: zolotogo provoda bol'she net)
val busS      = <zavod:satellite_bus>;
val lensS     = <zavod:lens>;

recipes.addShaped(busS, [
    [solarS,   plAlS,    solarS],
    [plAlS,    advS,     plAlS],
    [goldWire, plAlS,    null]
]);
// Navigatsionnyy (Transit, 1964): opornyy generator chastoty - schema, zolotye kontakty, folga, kondensatory.
recipes.addShaped(<zavod:satellite_nav>, [
    [circS,           <ore:plateGold>,         circS],
    [<zavod:tin_foil>, busS,                   <zavod:tin_foil>],
    [null,            <zavod:capacitor_paper>, null]
]);
// Meteo (TIROS, 1960): telekamera - tri linzy iz flint-stekla.
recipes.addShaped(<zavod:satellite_weather>, [
    [lensS, lensS, lensS],
    [null,  busS,  null],
    [null,  circS, null]
]);
// Razvedyvatel'nyy (Corona, 1960): dlinnofokusnaya optika i tsellyuloidnaya fotoplyonka (Zavod 1.56.12; bylo - bumaga).
recipes.addShaped(<zavod:satellite_recon>, [
    [lensS,                  <zavod:scope_optic>,    lensS],
    [<ore:dustSilver>,       busS,                   <ore:dustSilver>],
    [<zavod:celluloid_film>, <zavod:celluloid_film>, <zavod:celluloid_film>]
]);
// Svyazi (Telstar, 1962): retranslyator.
recipes.addShaped(<zavod:satellite_comm>, [
    [goldWire, advS,  goldWire],
    [circS,    busS,  circS],
    [null,     plAlS, null]
]);
// Stantsiya slezheniya: alyuminievaya tarelka, priyomnik, korpus mashiny IC2.
recipes.addShaped(<zavod:tracking_station>, [
    [plAlS,           plAlS,           plAlS],
    [goldWire,        advS,            goldWire],
    [<ore:plateSteel>, <IC2:blockMachine>, <ore:plateSteel>]
]);
// Radiostantsiya u mashiny: antenna, skhema, akkumulyator.
recipes.addShaped(<zavod:radio>, [
    [null,             goldWire,                 null],
    [<ore:plateSteel>, circS,                    <ore:plateSteel>],
    [<ore:plateSteel>, <IC2:itemBatREDischarged>, <ore:plateSteel>]
]);
// Navigator: priyomnik s ekranom.
recipes.addShaped(<zavod:navigator>, [
    [plAlS,    <minecraft:glass_pane>,   plAlS],
    [goldWire, circS,                    goldWire],
    [plAlS,    <IC2:itemBatREDischarged>, plAlS]
]);

// --- Raketa-nositel' (Zavod 1.54; 1.56.58 - bez Galacticraft; 1.57.91 - stolb 1x1x5 s kolliziey, kazhdaya chast' - svoy blok).
// Odnorazovaya, do 3 sputnikov; kerosin + okislitel' (zhidkiy kislorod Linde ili azotnaya kislota) po gruzu (B6 chat 2, config [satellites]);
// pusk - signal krasnogo kamnya (otschyot 10 s); nedoliv - avariya u stola, pereliv - sputniki sgoreli.
// Snizu vverkh: dvigatel'nyy otsek (uzel, zavod:launch_vehicle) -> baki 1-y stupeni -> 2-ya stupen' -> stupen' PN -> obtekatel';
// po 4 stabilizatora u otseka i u 2-y stupeni (u 2-y vdvoe koroche). Vsyo - verstak (plotnik - tol'ko pokrytiya).
// Sopla - kupronikelevaya (legirovannaya) stal'; baki - obychnaya stal' (ne greyutsya: zhar - v otseke); PN i obtekatel' - alyuminiy;
// otstrel stupeney i sbros obtekatelya - kapsyuli (gremuchaya rtut'); upravlenie - lampovye skhemy + akkumulyator.
val plSteelS = <ore:plateSteel>;
val plCuNiS  = <ore:plateAlloySteel>;
val pipeS    = <zavod:pipe_steel>;
val primerS  = <zavod:primer>;
val rivetS   = <ore:nuggetIron>;
// Dvigatel'nyy otsek: turbonasos (elektromotor IC2), 2 truby, 4 lista, 2 sopla iz kupronikelevoy stali.
recipes.addShaped(<zavod:launch_vehicle>, [
    [plSteelS, <IC2:itemRecipePart:1>, plSteelS],
    [pipeS,    plSteelS,               pipeS],
    [plCuNiS,  plSteelS,               plCuNiS]
]);
// Baki 1-y stupeni: 6 listov obychnoy stali, 2 truby (goryuchee i okislitel').
recipes.addShaped(<zavod:rocket_tank>, [
    [plSteelS, plSteelS, plSteelS],
    [pipeS,    null,     pipeS],
    [plSteelS, plSteelS, plSteelS]
]);
// 2-ya stupen': sopla iz kupronikelevoy stali, 4 lista, 2 truby, 2 kapsyulya na otstrel.
recipes.addShaped(<zavod:rocket_stage2>, [
    [plSteelS, primerS, plSteelS],
    [pipeS,    null,    pipeS],
    [plSteelS, plCuNiS, plSteelS]
]);
// Stupen' poleznoy nagruzki: alyuminiy, 2 lampovye skhemy (upravlenie), akkumulyator, 2 kapsyulya na otstrel.
recipes.addShaped(<zavod:rocket_payload>, [
    [plAlS,   circS,                     plAlS],
    [primerS, <IC2:itemBatREDischarged>, primerS],
    [plAlS,   circS,                     plAlS]
]);
// Nosovoy obtekatel': 5 alyuminievykh plastin, 2 kapsyulya na sbros.
recipes.addShaped(<zavod:rocket_fairing>, [
    [null,    plAlS, null],
    [plAlS,   plAlS, plAlS],
    [primerS, plAlS, primerS]
]);
// Stabilizatory: list na zaklyopkakh (zheleznye samorodki) -> 2; u 2-y stupeni vdvoe koroche - polovina lista.
recipes.addShaped(<zavod:rocket_fin> * 2, [
    [rivetS, plSteelS],
    [rivetS, plSteelS]
]);
recipes.addShaped(<zavod:rocket_fin_small> * 2, [
    [rivetS, plSteelS]
]);
