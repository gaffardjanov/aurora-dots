require("core")
--- этот кусочек кода для того чтобы обозначить что файлы конфига в /hypr/main
local config_dir = os.getenv("HOME") .. "/.config/hypr"
package.path = package.path .. ";" .. config_dir .. "/main/?.lua"
--- hypr conf
require("env")
require("execs")
require("rules")
require("input")
require("monitors")

--- themes
require("themes/general")
require("themes/animations")
require("themes/cursor")

