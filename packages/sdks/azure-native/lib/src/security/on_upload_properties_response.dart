// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties of On Upload malware scanning.
class const OnUploadPropertiesResponse({
  /// Defines the max GB to be scanned per Month. Set to -1 if no capping is needed.
  final pulumi.Input<int?>? capGBPerMonth,

  /// Indicates whether On Upload malware scanning should be enabled.
  final pulumi.Input<bool?>? isEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capGBPerMonth': ?capGBPerMonth,
      'isEnabled': ?isEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capGBPerMonth: pulumi.decodeOptionalInput(
        map['capGBPerMonth'],
        pulumi.decodeInt,
      ),
      isEnabled: pulumi.decodeOptionalInput(
        map['isEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
