// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WindowsWebAppSlotSiteConfigVirtualApplicationVirtualDirectory({
  /// The physical path for the Virtual Application.
  final pulumi.Input<String?>? physicalPath,

  /// The Virtual Path for the Virtual Application.
  final pulumi.Input<String?>? virtualPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalPath': ?physicalPath,
      'virtualPath': ?virtualPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      physicalPath: pulumi.decodeOptionalInput(
        map['physicalPath'],
        pulumi.decodeString,
      ),
      virtualPath: pulumi.decodeOptionalInput(
        map['virtualPath'],
        pulumi.decodeString,
      ),
    );
  }
}
