// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Individual port mappings for inbound NAT rule created for backend pool.
class const NatRulePortMappingResponse({
  /// Backend port.
  final pulumi.Input<int?>? backendPort,

  /// Frontend port.
  final pulumi.Input<int?>? frontendPort,

  /// Name of inbound NAT rule.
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
