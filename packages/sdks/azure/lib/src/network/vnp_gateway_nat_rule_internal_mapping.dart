// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VnpGatewayNatRuleInternalMapping({
  /// The string CIDR representing the address space for the VPN Gateway Nat Rule internal mapping.
  required final pulumi.Input<String> addressSpace,

  /// The single port range for the VPN Gateway Nat Rule internal mapping.
  final pulumi.Input<String?>? portRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpace': addressSpace,
      'portRange': ?portRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpace: pulumi.decodeInput(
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
