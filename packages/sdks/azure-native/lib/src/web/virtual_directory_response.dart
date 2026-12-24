// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Directory for virtual application.
class const VirtualDirectoryResponse({
  /// Physical path.
  final pulumi.Input<String?>? physicalPath,

  /// Path to virtual application.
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
