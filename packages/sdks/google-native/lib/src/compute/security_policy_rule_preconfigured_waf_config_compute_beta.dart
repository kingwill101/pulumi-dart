// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'security_policy_rule_preconfigured_waf_config_exclusion_compute_beta.dart';

class const SecurityPolicyRulePreconfiguredWafConfigComputeBeta({
  /// A list of exclusions to apply during preconfigured WAF evaluation.
  final pulumi.Input<
    List<SecurityPolicyRulePreconfiguredWafConfigExclusionComputeBeta>?
  >?
  exclusions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exclusions':
          ?pulumi.Input.mapOptionalInputValue<
            List<SecurityPolicyRulePreconfiguredWafConfigExclusionComputeBeta>,
            List<Map<String, dynamic>>
          >(
            exclusions,
            (value) =>
                pulumi.Input.encodeList<
                  SecurityPolicyRulePreconfiguredWafConfigExclusionComputeBeta,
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
          SecurityPolicyRulePreconfiguredWafConfigExclusionComputeBeta.fromMap,
        ),
      ),
    );
  }
}
