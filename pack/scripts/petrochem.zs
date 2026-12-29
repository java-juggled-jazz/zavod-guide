// ====================================================================================
// NEFTEKhIMIYa (neft' BuildCraft kak syr'yo, a ne tol'ko toplivo). Dobycha i peregonka - oil.zs (1.56.30).
// Neftepregonnyy zavod BC bez retsepta (1.56.30, snyat v zavod.jar): benzin - s atmosfernoy kolonny i krekinga.
// Pobochnye produkty iz nefti i topliva - v plotnike Forestry.
// Balans syroy nefti v DVS - cherez config/buildcraft/main.cfg (sm. README).
// ====================================================================================

// --- Pekovoe uglevolokno: ugol'naya pyl', propitannaya neftyanym pekom ---
// BYLO tol'ko 4 ugol'noy pyli (= koksa) na 1 volokno. TEPER' vtoroy put': 2 pyli + 250 mB nefti -> 2 volokna.
// v khimreaktore (TileReactor, 1.57.71): Carpenter <IC2:itemPartCarbonFibre> * 2

// --- Trotil: sm. explosives.zs (azotnaya kislota + toplivo). ---

// --- Sinteticheskiy kauchuk: butadien-stirol'nyy (SKS) iz lyogkoy fraktsii ---
// Butadien i stirol poluchayut krekingom benzinovoy fraktsii (toplivo); emul'sionnaya polimerizatsiya
// na kanifol'nom myle dayot sinteticheskiy LATEKS. Vulkanizatsiya - v parovom avtoklave, kak u natural'nogo.
// v khimreaktore (TileReactor, 1.57.71): Carpenter <IC2:itemHarz> * 4

// --- Sinteticheskiy kauchuk: butadien iz krekinga nefti - v khimreaktore Zavod (Zavod 1.56.8; bylo v transpozere TE) ---

// --- Sinteticheskoe volokno (akril): propilen iz nefti + azot iz selitry -> 8 nitey (= 2 shersti) ---
// v khimreaktore (TileReactor, 1.57.71): Carpenter <minecraft:string> * 8

// Sinteticheskaya neft' iz uglya - tol'ko reaktor vysokogo davleniya (Bergius); put' cherez konservnyy stanok snyat (1.57.190).

// Sinteticheskiy kauchuk po Lebedevu (SSSR, 1932) - v khimreaktore Zavod (Zavod 1.56.8; bylo v transpozere TE).

// ====================================================================================
// POROKh
// Dymnyy (selitra + sera + drevesnyy ugol', verstak): 2 selitry + sera + ugol' -> 1 porokh (BYLO u Railcraft 2).
// Bezdymnyy (nitrotsellyuloza, plotnik) - woodworking.zs: te zhe 2 selitry dayut 4 porokha.
// Udalyon skrytyy retsept IC2 "redstoun + ugol'naya pyl' -> 3 porokha" (porokh bez selitry).
// Izvlechenie sery iz porokha v ekstraktore otklyucheno (config/ic2/extractor.ini).
// ====================================================================================
recipes.remove(<minecraft:gunpowder>);
recipes.addShapeless(<minecraft:gunpowder>, [<Railcraft:dust:2>, <Railcraft:dust:2>, <ore:dustSulfur>, <ore:dustCharcoal>]);
