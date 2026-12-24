// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_windows_web_app_site_config_virtual_application_virtual_directory.dart';

class const GetWindowsWebAppSiteConfigVirtualApplication({
  /// The path on disk to the Virtual Directory
  required final pulumi.Input<String> physicalPath,

  /// Is this Application Pre-loaded at startup.
  required final pulumi.Input<bool> preload,

  /// A `virtualDirectory` block as defined below.
  required final pulumi.Input<
    List<GetWindowsWebAppSiteConfigVirtualApplicationVirtualDirectory>
  >
  virtualDirectories,

  /// The Virtual Path of the Virtual Directory.
  required final pulumi.Input<String> virtualPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalPath': physicalPath,
      'preload': preload,
      'virtualDirectories':
          pulumi.Input.mapInputValue<
            List<GetWindowsWebAppSiteConfigVirtualApplicationVirtualDirectory>,
            List<Map<String, dynamic>>
          >(
            virtualDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  GetWindowsWebAppSiteConfigVirtualApplicationVirtualDirectory,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'virtualPath': virtualPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      physicalPath: pulumi.decodeInput(
        map['physicalPath'],
        pulumi.decodeString,
      ),
      preload: pulumi.decodeInput(map['preload'], pulumi.decodeBool),
      virtualDirectories: pulumi.decodeInput(
        map['virtualDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWindowsWebAppSiteConfigVirtualApplicationVirtualDirectory.fromMap,
        ),
      ),
      virtualPath: pulumi.decodeInput(map['virtualPath'], pulumi.decodeString),
    );
  }
}
