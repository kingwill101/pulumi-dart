// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'windows_web_app_site_config_virtual_application_virtual_directory.dart';

class const WindowsWebAppSiteConfigVirtualApplication({
  /// The physical path for the Virtual Application.
  required final pulumi.Input<String> physicalPath,

  /// Should pre-loading be enabled.
  required final pulumi.Input<bool> preload,

  /// One or more `virtualDirectory` blocks as defined below.
  final pulumi.Input<
    List<WindowsWebAppSiteConfigVirtualApplicationVirtualDirectory>?
  >?
  virtualDirectories,

  /// The Virtual Path for the Virtual Application.
  required final pulumi.Input<String> virtualPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalPath': physicalPath,
      'preload': preload,
      'virtualDirectories':
          ?pulumi.Input.mapOptionalInputValue<
            List<WindowsWebAppSiteConfigVirtualApplicationVirtualDirectory>,
            List<Map<String, dynamic>>
          >(
            virtualDirectories,
            (value) =>
                pulumi.Input.encodeList<
                  WindowsWebAppSiteConfigVirtualApplicationVirtualDirectory,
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
      virtualDirectories: pulumi.decodeOptionalInput(
        map['virtualDirectories'],
        (value) => pulumi.decodeObjectList(
          value,
          WindowsWebAppSiteConfigVirtualApplicationVirtualDirectory.fromMap,
        ),
      ),
      virtualPath: pulumi.decodeInput(map['virtualPath'], pulumi.decodeString),
    );
  }
}
