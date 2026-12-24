// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_schedule_cross_region_copy_rule_deprecate_rule.dart';
import 'lifecycle_policy_policy_details_schedule_cross_region_copy_rule_retain_rule.dart';

class const LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRule({
  final pulumi.Input<String?>? cmkArn,
  final pulumi.Input<bool?>? copyTags,
  final pulumi.Input<
    LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleDeprecateRule?
  >?
  deprecateRule,
  required final pulumi.Input<bool> encrypted,
  final pulumi.Input<
    LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleRetainRule?
  >?
  retainRule,
  final pulumi.Input<String?>? target,

  /// Use only for DLM policies of `policy_type=IMAGE_MANAGEMENT`. The target Region or the ARN of the target Outpost for the snapshot copies.
  final pulumi.Input<String?>? targetRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmkArn': ?cmkArn,
      'copyTags': ?copyTags,
      'deprecateRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleDeprecateRule,
            Map<String, dynamic>
          >(deprecateRule, (value) => value.toMap()),
      'encrypted': encrypted,
      'retainRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleRetainRule,
            Map<String, dynamic>
          >(retainRule, (value) => value.toMap()),
      'target': ?target,
      'targetRegion': ?targetRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmkArn: pulumi.decodeOptionalInput(map['cmkArn'], pulumi.decodeString),
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      deprecateRule: pulumi.decodeOptionalObjectInput(
        map['deprecateRule'],
        LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleDeprecateRule
            .fromMap,
      ),
      encrypted: pulumi.decodeInput(map['encrypted'], pulumi.decodeBool),
      retainRule: pulumi.decodeOptionalObjectInput(
        map['retainRule'],
        LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRuleRetainRule
            .fromMap,
      ),
      target: pulumi.decodeOptionalInput(map['target'], pulumi.decodeString),
      targetRegion: pulumi.decodeOptionalInput(
        map['targetRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
