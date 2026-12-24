// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_response_compute_v1.dart';

class const SecurityPolicyRulePreconfiguredWafConfigResponseComputeV1({
  /// A list of exclusions to apply during preconfigured WAF evaluation.
  required final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeV1>
  >
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          pulumi.Input.mapInputValue<
            List<
              SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeV1
            >,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeV1,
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
          SecurityPolicyRulePreconfiguredWafConfigExclusionResponseComputeV1
              .fromMap,
        ),
      ),
    );
  }
}
