// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_security_policy_rule_preconfigured_waf_config_exclusion.dart';

class const GetSecurityPolicyRulePreconfiguredWafConfig({
  /// An exclusion to apply during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<GetSecurityPolicyRulePreconfiguredWafConfigExclusion>
  >
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          pulumi.Input.mapInputValue<
            List<GetSecurityPolicyRulePreconfiguredWafConfigExclusion>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  GetSecurityPolicyRulePreconfiguredWafConfigExclusion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exclusions: pulumi.decodeInput(
        map['exclusions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetSecurityPolicyRulePreconfiguredWafConfigExclusion.fromMap,
        ),
      ),
    );
  }
}
