// ====================================================================================
// BLOKOREZKA IC2 (Block Cutting Machine, blockMachine3:2) - TsEKh RASKROYa
// POChEMU: blokorezka delala to zhe, chto prokatka (blok -> 9 plastin) i pilorama. Svoey roli ne bylo.
// TEPER': tochnye ploskie detali, kotorye molotom i prokatom ne sdelat':
//   - plastiny lazurita (stal'noy disk) -> lapotronnye kristally
//   - vafel'ki kremniya (almaznyy disk): monokristall -> 4 podlozhki chipsetov (A49, 1.57.200)
//   - plastiny obsidiana (almaznyy disk) -> futerovka korpusa reaktora
// Kompressor bol'she ne pressuet pyl' lazurita i obsidiana v plastiny (config/ic2/compressor.ini).
// Diski: zheleznyy - myagkie metally i derevo, stal'noy - zhelezo i lazurit, almaznyy - stal', obsidian i kremniy.
// ====================================================================================

val lapisPlate    = <IC2:itemPlates:8>;
val obsidianPlate = <IC2:itemPlates:7>;

// Lapotronnyy kristall: BYLO 6 pyli lazurita. TEPER' 6 tochno narezannykh plastin lazurita,
// tol'ko plotnik: kristall rastyat na UU-materii (BYLO: na distillyate).
recipes.remove(<IC2:itemBatLamaCrystal>);
recipes.addShaped(<IC2:itemBatLamaCrystal:27>, [
    [lapisPlate, <IC2:itemPartCircuitAdv>, lapisPlate],
    [lapisPlate, <IC2:itemBatCrystal:*>,   lapisPlate],
    [lapisPlate, <IC2:itemPartCircuitAdv>, lapisPlate]
]);   // 5 mB UU ~ 15 mln EU

// Lopatka i rotor parovoy turbiny IC2 - snyaty vmeste s ney (1.57.190)
recipes.remove(<IC2:itemSteamTurbineBlade>);
recipes.remove(<IC2:itemSteamTurbine>);

// Sama mashina: dvizhok, provoda i pila v korpuse (reshenie igroka, 1.57.200). BYLO (rodnoy IC2): prodvinutaya skhema i prodvinutyy
// korpus - tupik: skheme nuzhny chipsety, chipsetam - vafel'ki s etoy pily.
recipes.remove(<IC2:blockMachine3:2>);
recipes.addShaped(<IC2:blockMachine3:2>, [
    [<IC2:itemCable>, <IC2:itemRecipePart:1>,             <IC2:itemCable>],
    [null,            <IC2:blockMachine:0>,               null],
    [null,            <IC2:itemIronBlockCuttingBlade:0>,  null]
]);
