fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'Alv'
description 'FiveM Roleplaying Framework'
version '0.0.1'

shared_scripts {
    'config.lua',
}

client_scripts {
    'client/main.lua',
    'client/functions.lua',
}

server_scripts {
    'server/main.lua',
    'server/functions.lua',
}

files {
    'html/index.html',
    'html/script.css',
    'html/script.js',
    'html/fonts/*.ttf'
}

ui_page 'html/index.html'

dependencies {
    'oxmysql' -- potential for built-in database handling?
}