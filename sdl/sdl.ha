use types::c;

const _event_quit = 0x100;

type _quit_event = struct {
	_type: u32,
	reserved: u32,
	timestamp: u64,
};

type _event = union {
	_type: u32,
	quit_event: _quit_event,
};

export type window = opaque;
export type event = (quit_event | u32);

export type quit_event = struct {
	timestamp: u64,
};

export fn poll_event(ev: *event) i32 = {
	let _ev: _event = _event { ... };
	_poll_event(&_ev);
	switch (_ev._type) {
	case _event_quit =>
		let eve: quit_event = quit_event {
			timestamp = (_ev as quit_event).timestamp,
		};
	};
};

// typedef struct SDL_QuitEvent
// {
//     SDL_EventType type; /**< ::SDL_EVENT_QUIT */
//     Uint32 reserved;
//     Uint64 timestamp;   /**< In nanoseconds, populated using SDL_GetTicksNS() */
// } SDL_QuitEvent;

export const init_video: u32 = 0x00000020;
export const init_events: u32 = 0x00004000;

export fn create_window(title: str, w: i32, h: i32, flags: u32) *window = {
	return _create_window(c::fromstr(title), w, h, flags);
};

export @symbol("SDL_Init") fn init(u32) int;
@symbol("SDL_CreateWindow") fn _create_window(
	title: *c::char, w: i32, h: i32, flags: u32) *window;
@symbol("SDL_PollEvent") fn _poll_event(event: *_event) int;
