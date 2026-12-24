// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetWindowsWebAppSiteConfigVirtualApplicationVirtualDirectory({
  /// The path on disk to the Virtual Directory
  required final pulumi.Input<String> physicalPath,

  /// The Virtual Path of the Virtual Directory.
  required final pulumi.Input<String> virtualPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'physicalPath': physicalPath,
      'virtualPath': virtualPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      physicalPath: pulumi.decodeInput(
        map['physicalPath'],
        pulumi.decodeString,
      ),
      virtualPath: pulumi.decodeInput(map['virtualPath'], pulumi.decodeString),
    );
  }
}
