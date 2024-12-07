-- Modify path for tests

local version = _VERSION:match("%d+%.%d+")

package.path =
    'lua/?.lua;' ..
    package.path

package.path =
    'lua_modules/share/lua/' ..
    version ..
    '/?.lua;lua_modules/share/lua/' ..
    version ..
    '/?/init.lua;' ..
    package.path

package.cpath =
    'lua_modules/lib/lua/' ..
    version ..
    '/?.so;' ..
    package.cpath

-- Expose tests

local luaunit = require('luaunit')

TestHsv = require('dunkel.hsv-test')
TestRgb = require('dunkel.rgb-test')

-- Run tests

os.exit(luaunit.LuaUnit.run())
