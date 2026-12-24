// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_security_policy_rule_match_config_layer4_config.dart';

class const OrganizationSecurityPolicyRuleMatchConfig({
  /// (Optional, Beta)
  /// Destination IP address range in CIDR format. Required for EGRESS rules.
  /// This field may only be specified when versionedExpr is set to FIREWALL.
  final pulumi.Input<List<String>?>? destIpRanges,

  /// (Optional, Beta)
  /// Pairs of IP protocols and ports that the rule should match.
  /// This field may only be specified when versionedExpr is set to FIREWALL.
  /// Structure is documented below.
  ///
  ///
  /// &lt;a name="nestedMatchConfigLayer4Config"&gt;&lt;/a&gt;The `layer4Config` block supports:
  final pulumi.Input<
    List<OrganizationSecurityPolicyRuleMatchConfigLayer4Config>?
  >?
  layer4Configs,

  /// Source IP address range in CIDR format. Required for
  /// INGRESS rules.
  final pulumi.Input<List<String>?>? srcIpRanges,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destIpRanges': ?destIpRanges,
      'layer4Configs':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationSecurityPolicyRuleMatchConfigLayer4Config>,
            List<Map<String, dynamic>>
          >(
            layer4Configs,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSecurityPolicyRuleMatchConfigLayer4Config,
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
          OrganizationSecurityPolicyRuleMatchConfigLayer4Config.fromMap,
        ),
      ),
      srcIpRanges: pulumi.decodeOptionalInput(
        map['srcIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
