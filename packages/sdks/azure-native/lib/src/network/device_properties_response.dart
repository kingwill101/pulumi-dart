// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// List of properties of the device.
class const DevicePropertiesResponse({
  /// Model of the device.
  final pulumi.Input<String?>? deviceModel,

  /// Name of the device Vendor.
  final pulumi.Input<String?>? deviceVendor,

  /// Link speed.
  final pulumi.Input<int?>? linkSpeedInMbps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deviceModel': ?deviceModel,
      'deviceVendor': ?deviceVendor,
      'linkSpeedInMbps': ?linkSpeedInMbps,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deviceModel: pulumi.decodeOptionalInput(
        map['deviceModel'],
        pulumi.decodeString,
      ),
      deviceVendor: pulumi.decodeOptionalInput(
        map['deviceVendor'],
        pulumi.decodeString,
      ),
      linkSpeedInMbps: pulumi.decodeOptionalInput(
        map['linkSpeedInMbps'],
        pulumi.decodeInt,
      ),
    );
  }
}
