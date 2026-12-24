// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_response.dart';

class const SecurityPolicyRulePreconfiguredWafConfigResponse({
  /// A list of exclusions to apply during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionResponse>
  >
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          pulumi.Input.mapInputValue<
            List<SecurityPolicyRulePreconfiguredWafConfigExclusionResponse>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionResponse,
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
          SecurityPolicyRulePreconfiguredWafConfigExclusionResponse.fromMap,
        ),
      ),
    );
  }
}
