// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Vpn NatRule mapping.
class const VpnNatRuleMappingResponse({
  /// Address space for Vpn NatRule mapping.
  final pulumi.Input<String?>? addressSpace,

  /// Port range for Vpn NatRule mapping.
  final pulumi.Input<String?>? portRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': ?addressSpace,
      'portRange': ?portRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeOptionalInput(
        map['addressSpace'],
        pulumi.decodeString,
      ),
      portRange: pulumi.decodeOptionalInput(
        map['portRange'],
        pulumi.decodeString,
      ),
    );
  }
}
