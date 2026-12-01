minetest.register_node("clay:clay", {
	description = S("Clay"),
	tiles = {"default_clay.png"},
	groups = {crumbly = 3},
	drop = "clay:clay_lump 4",
	sounds = {};
})