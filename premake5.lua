-- tinyexr's zip decoder needs miniz, which tinyexr ships in deps/miniz (assimp's zlib has no mz_* API, so it can't stand in).
-- miniz is built as one static C library. The TINYEXR_IMPLEMENTATION translation unit is engine-side
-- (Afro-Editor/src/Baker/Importers/TinyExrImpl.cpp), so no tinyexr source is compiled from here.
-- Editor only: the baker reads .exr with it; the runtime (Afro, Sandbox) never links it.
--
-- Projects call UseTinyEXR() for the include folders and the library. Generated project files go to bin-int/projects/.

local root = _SCRIPT_DIR

TinyEXRIncludeDirs = { root, root .. "/deps/miniz" }

function UseTinyEXR()
    includedirs(TinyEXRIncludeDirs)
    links { "miniz" }
end

project "miniz"
    location("%{wks.location}/bin-int/projects/%{prj.name}")
    kind "StaticLib"
    language "C"
    staticruntime "on"

    targetdir("%{wks.location}/bin/" .. outputdir .. "/%{prj.name}")
    objdir("%{wks.location}/bin-int/" .. outputdir .. "/%{prj.name}")

    files
    {
        root .. "/deps/miniz/miniz.h",
        root .. "/deps/miniz/miniz.c",
    }

    filter "system:windows"
        systemversion "latest"

    filter "configurations:Debug"
        runtime "Debug"
        symbols "on"

    filter "configurations:Release or configurations:Dist"
        runtime "Release"
        optimize "on"
    filter {}
