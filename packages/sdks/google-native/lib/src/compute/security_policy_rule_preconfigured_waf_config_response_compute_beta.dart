// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_response_compute_beta.dart';

class const SecurityPolicyRulePreconfiguredWafConfigResponseComputeBeta({
  /// A list of exclusions to apply during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeBeta>
  >
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeBeta
            >,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeBeta,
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
          SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeBeta
              .fromMap,
        ),
      ),
    );
  }
}
