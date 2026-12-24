// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lifecycle_policy_policy_details_schedule_archive_rule.dart';
import 'lifecycle_policy_policy_details_schedule_create_rule.dart';
import 'lifecycle_policy_policy_details_schedule_cross_region_copy_rule.dart';
import 'lifecycle_policy_policy_details_schedule_deprecate_rule.dart';
import 'lifecycle_policy_policy_details_schedule_fast_restore_rule.dart';
import 'lifecycle_policy_policy_details_schedule_retain_rule.dart';
import 'lifecycle_policy_policy_details_schedule_share_rule.dart';

class const LifecyclePolicyPolicyDetailsSchedule({
  /// Specifies a snapshot archiving rule for a schedule. See `archiveRule` block.
  final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleArchiveRule?>?
  archiveRule,
  final pulumi.Input<bool?>? copyTags,

  /// See the `createRule` block. Max of 1 per schedule.
  required final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleCreateRule>
  createRule,

  /// See the `crossRegionCopyRule` block. Max of 3 per schedule.
  final pulumi.Input<
    List<LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRule>?
  >?
  crossRegionCopyRules,
  final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleDeprecateRule?>?
  deprecateRule,

  /// See the `fastRestoreRule` block. Max of 1 per schedule.
  final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleFastRestoreRule?>?
  fastRestoreRule,
  required final pulumi.Input<String> name,
  required final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleRetainRule>
  retainRule,

  /// See the `shareRule` block. Max of 1 per schedule.
  final pulumi.Input<LifecyclePolicyPolicyDetailsScheduleShareRule?>? shareRule,

  /// A map of tag keys and their values. DLM lifecycle policies will already tag the snapshot with the tags on the volume. This configuration adds extra tags on top of these.
  final pulumi.Input<Map<String, String>?>? tagsToAdd,

  /// A map of tag keys and variable values, where the values are determined when the policy is executed. Only `$(instance-id)` or `$(timestamp)` are valid values. Can only be used when `resourceTypes` is `INSTANCE`.
  final pulumi.Input<Map<String, String>?>? variableTags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'archiveRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleArchiveRule,
            Map<String, dynamic>
          >(archiveRule, (value) => value.toMap()),
      'copyTags': ?copyTags,
      'createRule':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailsScheduleCreateRule,
            Map<String, dynamic>
          >(createRule, (value) => value.toMap()),
      'crossRegionCopyRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRule>,
            List<Map<String, dynamic>>
          >(
            crossRegionCopyRules,
            (value) =>
                pulumi.Input.encodeList<
                  LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'deprecateRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleDeprecateRule,
            Map<String, dynamic>
          >(deprecateRule, (value) => value.toMap()),
      'fastRestoreRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleFastRestoreRule,
            Map<String, dynamic>
          >(fastRestoreRule, (value) => value.toMap()),
      'name': name,
      'retainRule':
          pulumi.Input.mapInputValue<
            LifecyclePolicyPolicyDetailsScheduleRetainRule,
            Map<String, dynamic>
          >(retainRule, (value) => value.toMap()),
      'shareRule':
          ?pulumi.Input.mapOptionalInputValue<
            LifecyclePolicyPolicyDetailsScheduleShareRule,
            Map<String, dynamic>
          >(shareRule, (value) => value.toMap()),
      'tagsToAdd': ?tagsToAdd,
      'variableTags': ?variableTags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      archiveRule: pulumi.decodeOptionalObjectInput(
        map['archiveRule'],
        LifecyclePolicyPolicyDetailsScheduleArchiveRule.fromMap,
      ),
      copyTags: pulumi.decodeOptionalInput(map['copyTags'], pulumi.decodeBool),
      createRule: pulumi.decodeObjectInput(
        map['createRule'],
        LifecyclePolicyPolicyDetailsScheduleCreateRule.fromMap,
      ),
      crossRegionCopyRules: pulumi.decodeOptionalInput(
        map['crossRegionCopyRules'],
        (value) => pulumi.decodeObjectList(
          value,
          LifecyclePolicyPolicyDetailsScheduleCrossRegionCopyRule.fromMap,
        ),
      ),
      deprecateRule: pulumi.decodeOptionalObjectInput(
        map['deprecateRule'],
        LifecyclePolicyPolicyDetailsScheduleDeprecateRule.fromMap,
      ),
      fastRestoreRule: pulumi.decodeOptionalObjectInput(
        map['fastRestoreRule'],
        LifecyclePolicyPolicyDetailsScheduleFastRestoreRule.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      retainRule: pulumi.decodeObjectInput(
        map['retainRule'],
        LifecyclePolicyPolicyDetailsScheduleRetainRule.fromMap,
      ),
      shareRule: pulumi.decodeOptionalObjectInput(
        map['shareRule'],
        LifecyclePolicyPolicyDetailsScheduleShareRule.fromMap,
      ),
      tagsToAdd: pulumi.decodeOptionalInput(
        map['tagsToAdd'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      variableTags: pulumi.decodeOptionalInput(
        map['variableTags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
