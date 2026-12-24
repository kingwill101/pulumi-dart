// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBackendAddressPoolBackendAddressInboundNatRulePortMapping({
  /// The Backend Port of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool Address.
  required final pulumi.Input<int> backendPort,

  /// The Frontend Port of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool Address.
  required final pulumi.Input<int> frontendPort,

  /// The name of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool Address.
  required final pulumi.Input<String> inboundNatRuleName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendPort': backendPort,
      'frontendPort': frontendPort,
      'inboundNatRuleName': inboundNatRuleName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendPort: pulumi.decodeInput(map['backendPort'], pulumi.decodeInt),
      frontendPort: pulumi.decodeInput(map['frontendPort'], pulumi.decodeInt),
      inboundNatRuleName: pulumi.decodeInput(
        map['inboundNatRuleName'],
        pulumi.decodeString,
      ),
    );
  }
}
