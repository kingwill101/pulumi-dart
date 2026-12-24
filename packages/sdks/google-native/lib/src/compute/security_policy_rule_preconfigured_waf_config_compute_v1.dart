// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_compute_v1.dart';

class const SecurityPolicyRulePreconfiguredWafConfigComputeV1({
  /// A list of exclusions to apply during preconfigured WAF evaluation.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionComputeV1>?
  >?
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRulePreconfiguredWafConfigExclusionComputeV1>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionComputeV1,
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
          SecurityPolicyRulePreconfiguredWafConfigExclusionComputeV1.fromMap,
        ),
      ),
    );
  }
}
