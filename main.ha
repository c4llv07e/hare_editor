use fmt;
use sdl;

export fn main() void = {
	let is_running: bool = true;
	if (sdl::init(sdl::init_video | sdl::init_events) != 0) {
		fmt::fatal("can't init SDL");
	};
	let window: *sdl::window = sdl::create_window("test", 0x800, 0x600, 0);
	for (is_running) {
		return;
	};
	fmt::print("hello world")!;
};
