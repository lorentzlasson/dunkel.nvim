all:

test:
	lua lua/dunkel/test.lua -o TAP

install-test-dependecies:
	luarocks install luaunit --tree lua_modules
	luarocks install inspect --tree lua_modules

clear-dependencies:
	rm -rf lua/dunkel/deps

