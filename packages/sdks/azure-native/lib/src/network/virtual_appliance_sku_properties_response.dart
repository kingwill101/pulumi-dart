// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network Virtual Appliance Sku Properties.
class const VirtualApplianceSkuPropertiesResponse({
  /// Virtual Appliance Scale Unit.
  final pulumi.Input<String?>? bundledScaleUnit,

  /// Virtual Appliance Version.
  final pulumi.Input<String?>? marketPlaceVersion,

  /// Virtual Appliance Vendor.
  final pulumi.Input<String?>? vendor,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bundledScaleUnit': ?bundledScaleUnit,
      'marketPlaceVersion': ?marketPlaceVersion,
      'vendor': ?vendor,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bundledScaleUnit: pulumi.decodeOptionalInput(
        map['bundledScaleUnit'],
        pulumi.decodeString,
      ),
      marketPlaceVersion: pulumi.decodeOptionalInput(
        map['marketPlaceVersion'],
        pulumi.decodeString,
      ),
      vendor: pulumi.decodeOptionalInput(map['vendor'], pulumi.decodeString),
    );
  }
}
