local LocationDir = 'solution/%{_ACTION}'

workspace 'Project'
	location(LocationDir)
	configurations { 'Debug', 'Release' }

	objdir(path.join(LocationDir, 'obj')) -- premake adds $(configName)/$(AppName)
	targetdir(path.join(LocationDir, 'bin/%{cfg.buildcfg}'))
	startproject 'app'

project 'app'
	kind 'ConsoleApp'
	targetname 'app'

	files {
		'src/main.cpp',
		'src/includedirsafter/header.h', -- should be included
	}

	-- includedirs { 'src/includedirsafter' } -- would be equivalent here if `includedirsafter` is not supported
	includedirsafter { 'src/includedirsafter' } 
