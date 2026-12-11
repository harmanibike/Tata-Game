@tool
extends EditorPlugin

var export_plugin: AndroidExportPlugin

func _enter_tree():
    export_plugin = AndroidExportPlugin.new()
    add_export_plugin(export_plugin)

func _exit_tree():
    remove_export_plugin(export_plugin)
    export_plugin = null

class AndroidExportPlugin extends EditorExportPlugin:
    var _plugin_name = "TataRetroSAF"

    func _supports_platform(platform):
        return platform is EditorExportPlatformAndroid

    func _get_android_libraries(platform, debug):
        if debug:
            return PackedStringArray(["TataRetroSAF/bin/debug/TataRetroSAF-debug.aar"])
        return PackedStringArray(["TataRetroSAF/bin/release/TataRetroSAF-release.aar"])

    func _get_name():
        return _plugin_name
