if(message_show) {
	draw_set_font(messagefnt);
	draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_black);
	
	draw_text(x, y - 10, message_text);
	
	draw_set_font(-1);
	
	draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}