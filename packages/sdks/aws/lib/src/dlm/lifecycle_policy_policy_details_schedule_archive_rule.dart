// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_schedule_archive_rule_archive_retain_rule.dart';

class const LifecyclePolicyPolicyDetailsScheduleArchiveRule({
  /// Information about the retention period for the snapshot archiving rule. See the `archiveRetainRule` block.
  required final pulumi.Input<
    LifecyclePolicyPolicyDetailsScheduleArchiveRuleArchiveRetainRule
  >
  archiveRetainRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveRetainRule':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailsScheduleArchiveRuleArchiveRetainRule,
            Map<String, dynamic>
          >(archiveRetainRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveRetainRule: pulumi.decodeObjectInput(
        map['archiveRetainRule'],
        LifecyclePolicyPolicyDetailsScheduleArchiveRuleArchiveRetainRule
            .fromMap,
      ),
    );
  }
}
