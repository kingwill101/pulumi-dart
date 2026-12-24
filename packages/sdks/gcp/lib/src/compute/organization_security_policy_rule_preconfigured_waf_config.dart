// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_security_policy_rule_preconfigured_waf_config_exclusion.dart';

class const OrganizationSecurityPolicyRulePreconfiguredWafConfig({
  /// An exclusion to apply during preconfigured WAF evaluation.
  /// Structure is documented below.
  final pulumi.Input<
    List<OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusion>?
  >?
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeOptionalInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationSecurityPolicyRulePreconfiguredWafConfigExclusion.fromMap,
        ),
      ),
    );
  }
}
