// PIROLIZNAYa PECh' (Zavod 1.56.27, SPEC A3): sukhaya peregonka dereva v zheleznykh retortakh.
// ====================================================================================
// Retorta: 64 brevna -> 64 drevesnogo uglya + 2560 mB drevesnogo gaza + 1280 mB kreozota + 6400 mB zhizhki
// (drevesnyy uksus) za 5 minut. Vertikal'naya retorta 2x2x4 (A38) - 4 zagruzki. Pervaya pyataya tsikla - sushka
// bez gaza; dal'she retorta greetsya svoim gazom (kraynyaya zagruzka 40%, srednyaya 30% gaza).
// Syr'yo (A38): brevna; sazhentsy - 16 uglya na 64; opilki - 16 poroshka drevesnogo uglya (Railcraft) na 64; biomassa IC2 - 8 uglya. Rastopka - tol'ko
// na sushku pervoy zagruzki; 1000 mB gaza pech' derzhit sebe. Izlishek gaza - v zhidkostnuyu topku Railcraft (1000/vedro).
// Zhizhka - lesokhimiya (1.56.28, woodchem.zs): metanol, atsetat kal'tsiya -> atseton, uksusnaya kislota, formalin, bakelit.
// Energiya: ugol' 160 + kreozot 96 + gaz 40 = 296 tikov < brevna 300.
// ====================================================================================

// Golovnaya retorta: kirpichnaya kladka, zheleznaya retorta, mednyy kondensator, topka.
recipes.addShaped(<zavod:pyrolysis_oven>, [
    [<ore:plateCopper>,        <ore:plateIron>,           <ore:plateCopper>],
    [<ore:plateIron>,          <minecraft:furnace>,       <ore:plateIron>],
    [<minecraft:brick_block>,  <minecraft:brick_block>,   <minecraft:brick_block>]
]);

// Korpus kolonny (A38, Zavod 1.57.54): kirpichnaya obmurovka vokrug stal'noy retorty; kolonna 2x2x4 = uzel + 15 korpusov.
// Bez kolonny uzel stoit. Kolonna derzhit 4 zagruzki po 64 (kak staryy ryad iz golovnoy i 3 sektsiy; sektsii snyaty).
recipes.addShaped(<zavod:pyrolysis_oven_shell> * 4, [
    [<minecraft:brick_block>,  <ore:plateIron>,           <minecraft:brick_block>],
    [<ore:plateIron>,          null,                      <ore:plateIron>],
    [<minecraft:brick_block>,  <minecraft:brick_block>,   <minecraft:brick_block>]
]);
