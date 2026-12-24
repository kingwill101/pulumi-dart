// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_policy_rule_actions_base_blob.dart';
import 'management_policy_rule_actions_snapshot.dart';
import 'management_policy_rule_actions_version.dart';

class const ManagementPolicyRuleActions({
  /// A `baseBlob` block as documented below.
  final pulumi.Input<ManagementPolicyRuleActionsBaseBlob?>? baseBlob,

  /// A `snapshot` block as documented below.
  final pulumi.Input<ManagementPolicyRuleActionsSnapshot?>? snapshot,

  /// A `version` block as documented below.
  final pulumi.Input<ManagementPolicyRuleActionsVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseBlob':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyRuleActionsBaseBlob,
            Map<String, dynamic>
          >(baseBlob, (value) => value.toMap()),
      'snapshot':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyRuleActionsSnapshot,
            Map<String, dynamic>
          >(snapshot, (value) => value.toMap()),
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            ManagementPolicyRuleActionsVersion,
            Map<String, dynamic>
          >(version, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseBlob: pulumi.decodeOptionalObjectInput(
        map['baseBlob'],
        ManagementPolicyRuleActionsBaseBlob.fromMap,
      ),
      snapshot: pulumi.decodeOptionalObjectInput(
        map['snapshot'],
        ManagementPolicyRuleActionsSnapshot.fromMap,
      ),
      version: pulumi.decodeOptionalObjectInput(
        map['version'],
        ManagementPolicyRuleActionsVersion.fromMap,
      ),
    );
  }
}
