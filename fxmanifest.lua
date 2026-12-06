-- ZayDaDev Development | Booster Exclusive
fx_version 'cerulean'
game 'gta5'
author 'ZayDaDev Development'
version '1.2.0'
lua54 'yes'
name 'ZayDaDev-TV'
description 'ox_target TV controls with ox_lib URL paste support'
shared_scripts { '@ox_lib/init.lua', 'config.lua' }
client_script 'client.lua'
server_script 'server.lua'
ui_page 'html/control.html'
files { 'html/index.html', 'html/control.html', 'html/control.js', 'html/control.css', 'html/logo.webp' }
dependencies { 'ox_lib', 'ox_target' }
