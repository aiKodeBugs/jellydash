var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_set_font(startfnt);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_set_color(c_white);

draw_text(gw * 0.5, gh * 0.35, "LEVELS COMPLETE!");
draw_text(gw * 0.5, gh * 0.55, "Press R to Replay");
draw_text(gw * 0.5, gh * 0.68, "Press ENTER for Title");

draw_set_font(-1);
draw_set_halign(fa_left);
draw_set_valign(fa_top);