// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_matcher_config_layer4_config_compute_beta.dart';

class const SecurityPolicyRuleMatcherConfigComputeBeta({
  /// CIDR IP address range. This field may only be specified when versioned_expr is set to FIREWALL.
  final pulumi.Input<List<String>?>? destIpRanges,

  /// Pairs of IP protocols and ports that the rule should match. This field may only be specified when versioned_expr is set to FIREWALL.
  final pulumi.Input<
    List<SecurityPolicyRuleMatcherConfigLayer4ConfigComputeBeta>?
  >?
  layer4Configs,

  /// CIDR IP address range. Maximum number of src_ip_ranges allowed is 10.
  final pulumi.Input<List<String>?>? srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRanges': ?destIpRanges,
      'layer4Configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRuleMatcherConfigLayer4ConfigComputeBeta>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleMatcherConfigLayer4ConfigComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcIpRanges': ?srcIpRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destIpRanges: pulumi.decodeOptionalInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      layer4Configs: pulumi.decodeOptionalInput(
        map['layer4Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleMatcherConfigLayer4ConfigComputeBeta.fromMap,
        ),
      ),
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
