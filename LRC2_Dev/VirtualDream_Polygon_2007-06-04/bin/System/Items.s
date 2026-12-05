// Items Description Script

item "Life Potion"
{
	title "Life Potion";
	desc "Restore 50 points of life";
	texture "resources\orange_potion.t";
	rect 0.0,0.0,1.0,1.0;
	use
	{
		addhpt 50,1.0;
		psfx "Magic FX0";
	}
}

item "Green Leaf"
{
	title "Mana Leaf";
	desc "Restore 10 points of mana";
	texture "resources\green_leaf.t";
	rect 0.0,0.0,1.0,1.0;
	use
	{
		addmpt 10,1.0f;
	}
}

item "Amulet"
{
	title "Rune of Cold";
	desc "Call Ice Grass spell on selected target. Consume 20 mana points. Do 60-90 hp damage";
	texture "resources\ornament_amulet.t";
	rect 0.0,0.0,1.0,1.0;
}

item "Fire Rune"
{
	title "Fire Rune";
	desc "Cast 'Burn' spell lvl 2 on selected target for 5 secons. Do 17 hp damage per second.";
	texture "resources\ornament_amulet.t";
	rect 0.0,0.0,1.0,1.0;
	use
	{
		castspell "Burn,2,5";
	}
}