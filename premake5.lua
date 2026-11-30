workspace "Bodon_Engine"
    configurations { "Debug", "Release" }
    language "C++"
    cppdialect "C++20"
    architecture "x64"
    outputdir = "%{cfg.buildcfg}-%{cfg.system}-%{cfg.architecture}"
    startproject "Sandbox"


filter "configurations:Debug"
    optimize "Off"
    symbols "On"

filter "configurations:Release"
    optimize "On"

project "Bodon"
    kind "StaticLib"
    location "Bodon"

    files { "Bodon/**.cpp", "Bodon/**.h", "vendor/glad/glad.c" }
    
    includedirs { "vendor/includes" }
    libdirs { "vendor/libraries"}
    links { "glfw3", "opengl32"}
    
    targetname "Bodon"
    targetdir ("bin/" .. outputdir .. "/%{prj.name}")
    objdir ("bin-int/" .. outputdir .. "/%{prj.name}")

project "Sandbox"
    kind "ConsoleApp"
    location "Sandbox"
    files { "Sandbox/TestGame/main.cpp" }

    includedirs { "Bodon", "vendor/includes" }
    links { "Bodon" }

    targetdir ("bin/" .. outputdir .. "/%{prj.name}")
    objdir ("bin-int/" .. outputdir .. "/%{prj.name}")
    
    debugdir "%{wks.location}"
    postbuildcommands { '{COPYDIR} "%{wks.location}/assets" "%{cfg.targetdir}/assets"' }
