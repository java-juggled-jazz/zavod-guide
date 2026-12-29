// Kolyuchaya provoloka (Zavod 1.57.183, A61, docs/wire.md). Zheleznye prut'ya i kol'ya (do 1.57.190 - zheleznyy provod IC2, teper' on stalealyuminievyy kabel').
val ironBars = <minecraft:iron_bars>;

recipes.addShaped(<zavod:barbed_wire> * 4, [
    [ironBars, <ore:stickWood>, ironBars],
    [ironBars, <ore:stickWood>, ironBars],
    [ironBars, <ore:stickWood>, ironBars]
]);

// Pod tokom (1.57.196): ta zhe provoloka na farforovyh izolyatorah, 1 izolyator na kol. Kabel' IC2 k lyubomu zvenu.
recipes.addShapeless(<zavod:barbed_wire_live>, [<zavod:barbed_wire>, <zavod:insulator>]);
