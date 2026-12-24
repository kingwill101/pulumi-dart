// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_gateway_policy_rule_settings_dns_resolvers_ipv4.dart';
import 'zero_trust_gateway_policy_rule_settings_dns_resolvers_ipv6.dart';

class const ZeroTrustGatewayPolicyRuleSettingsDnsResolvers({
  final pulumi.Input<List<ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv4>?>?
  ipv4s,
  final pulumi.Input<List<ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv6>?>?
  ipv6s,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4s':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv4>,
            List<Map<String, dynamic>>
          >(
            ipv4s,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv4,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ipv6s':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv6>,
            List<Map<String, dynamic>>
          >(
            ipv6s,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv6,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4s: pulumi.decodeOptionalInput(
        map['ipv4s'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv4.fromMap,
        ),
      ),
      ipv6s: pulumi.decodeOptionalInput(
        map['ipv6s'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustGatewayPolicyRuleSettingsDnsResolversIpv6.fromMap,
        ),
      ),
    );
  }
}
