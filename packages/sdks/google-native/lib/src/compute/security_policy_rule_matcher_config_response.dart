// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_matcher_config_destination_port_response.dart';
import 'security_policy_rule_matcher_config_layer4_config_response.dart';

class const SecurityPolicyRuleMatcherConfigResponse({
  /// CIDR IP address range. This field may only be specified when versioned_expr is set to FIREWALL.
  required final pulumi.Input<List<String>> destIpRanges,

  /// Pairs of IP protocols and ports that the rule should match. This field may only be specified when versioned_expr is set to FIREWALL.
  required final pulumi.Input<
    List<SecurityPolicyRuleMatcherConfigDestinationPortResponse>
  >
  destPorts,

  /// Pairs of IP protocols and ports that the rule should match. This field may only be specified when versioned_expr is set to FIREWALL.
  required final pulumi.Input<
    List<SecurityPolicyRuleMatcherConfigLayer4ConfigResponse>
  >
  layer4Configs,

  /// CIDR IP address range. Maximum number of src_ip_ranges allowed is 10.
  required final pulumi.Input<List<String>> srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRanges': destIpRanges,
      'destPorts':
          pulumi.Input.mapInputValue<
            List<SecurityPolicyRuleMatcherConfigDestinationPortResponse>,
            List<Map<String, dynamic>>
          >(
            destPorts,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleMatcherConfigDestinationPortResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'layer4Configs':
          pulumi.Input.mapInputValue<
            List<SecurityPolicyRuleMatcherConfigLayer4ConfigResponse>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRuleMatcherConfigLayer4ConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'srcIpRanges': srcIpRanges,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destIpRanges: pulumi.decodeInput(
        map['destIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      destPorts: pulumi.decodeInput(
        map['destPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleMatcherConfigDestinationPortResponse.fromMap,
        ),
      ),
      layer4Configs: pulumi.decodeInput(
        map['layer4Configs'],
        (value) => pulumi.decodeObjectList(
          value,
          SecurityPolicyRuleMatcherConfigLayer4ConfigResponse.fromMap,
        ),
      ),
      srcIpRanges: pulumi.decodeInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
