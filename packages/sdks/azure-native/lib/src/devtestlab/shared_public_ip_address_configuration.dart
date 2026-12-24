// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'inbound_nat_rule.dart';

/// Properties of a virtual machine that determine how it is connected to a load balancer.
class const SharedPublicIpAddressConfiguration({
  /// The incoming NAT rules
  final pulumi.Input<List<InboundNatRule>?>? inboundNatRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'inboundNatRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<InboundNatRule>,
            List<Map<String, dynamic>>
          >(
            inboundNatRules,
            (value) =>
                pulumi.Input.encodeList<InboundNatRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inboundNatRules: pulumi.decodeOptionalInput(
        map['inboundNatRules'],
        (value) => pulumi.decodeObjectList(value, InboundNatRule.fromMap),
      ),
    );
  }
}
