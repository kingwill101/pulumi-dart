// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_nat_rule_response.dart';

/// Properties of a virtual machine that determine how it is connected to a load balancer.
class const SharedPublicIpAddressConfigurationResponse({
  /// The incoming NAT rules
  final pulumi.Input<List<InboundNatRuleResponse>?>? inboundNatRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatRuleResponse>,
            List<Map<String, dynamic>>
          >(
            inboundNatRules,
            (value) =>
                pulumi.Input.encodeList<
                  InboundNatRuleResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundNatRules: pulumi.decodeOptionalInput(
        map['inboundNatRules'],
        (value) =>
            pulumi.decodeObjectList(value, InboundNatRuleResponse.fromMap),
      ),
    );
  }
}
