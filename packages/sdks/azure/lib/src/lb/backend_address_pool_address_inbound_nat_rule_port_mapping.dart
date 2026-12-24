// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BackendAddressPoolAddressInboundNatRulePortMapping({
  /// The Backend Port of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool Address.
  final pulumi.Input<int?>? backendPort,

  /// The Frontend Port of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool Address.
  final pulumi.Input<int?>? frontendPort,

  /// The name of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool Address.
  final pulumi.Input<String?>? inboundNatRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': ?backendPort,
      'frontendPort': ?frontendPort,
      'inboundNatRuleName': ?inboundNatRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      frontendPort: pulumi.decodeOptionalInput(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      inboundNatRuleName: pulumi.decodeOptionalInput(
        map['inboundNatRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
