// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'snapshot_recycle_bin_policy_rule.dart';
import 'snapshot_recycle_bin_policy_system_rule.dart';

/// Input properties used for looking up and filtering SnapshotRecycleBinPolicy resources.
class const SnapshotRecycleBinPolicyState({
  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The rules for the snapshot recycle bin policy. The key name is either 'default'
  /// or namespaced name of the tag value which can be in the format:
  /// {organization_id}/{tag_key_short_name}/{tag_value_short_name} or
  /// {project_id}/{tag_key_short_name}/{tag_value_short_name} or
  /// {project_number}/{tag_key_short_name}/{tag_value_short_name}. The default rule is
  /// applied if snapshots do not have any of these tags. The value is the rule for the key.
  /// Structure is documented below.
  final pulumi.Input<List<SnapshotRecycleBinPolicyRule>?>? rules,

  /// The system rules for snapshot recycle bin policy. Defines the default rule that applies if no customer-defined
  /// rule matches.
  /// Structure is documented below.
  final pulumi.Input<List<SnapshotRecycleBinPolicySystemRule>?>? systemRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'project': ?project,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SnapshotRecycleBinPolicyRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  SnapshotRecycleBinPolicyRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'systemRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<SnapshotRecycleBinPolicySystemRule>,
            List<Map<String, dynamic>>
          >(
            systemRules,
            (value) =>
                pulumi.Input.encodeList<
                  SnapshotRecycleBinPolicySystemRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          SnapshotRecycleBinPolicyRule.fromMap,
        ),
      ),
      systemRules: pulumi.decodeOptionalInput(
        map['systemRules'],
        (value) => pulumi.decodeObjectList(
          value,
          SnapshotRecycleBinPolicySystemRule.fromMap,
        ),
      ),
    );
  }
}
