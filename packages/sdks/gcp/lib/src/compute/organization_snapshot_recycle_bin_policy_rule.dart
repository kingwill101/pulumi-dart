// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_snapshot_recycle_bin_policy_rule_standard_snapshots.dart';

class const OrganizationSnapshotRecycleBinPolicyRule({
  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,

  /// The rule config for standard snapshots.
  /// Structure is documented below.
  final pulumi.Input<
    OrganizationSnapshotRecycleBinPolicyRuleStandardSnapshots?
  >?
  standardSnapshots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'standardSnapshots':
          ?pulumi.Input.mapOptionalInputValue<
            OrganizationSnapshotRecycleBinPolicyRuleStandardSnapshots,
            Map<String, dynamic>
          >(standardSnapshots, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      standardSnapshots: pulumi.decodeOptionalObjectInput(
        map['standardSnapshots'],
        OrganizationSnapshotRecycleBinPolicyRuleStandardSnapshots.fromMap,
      ),
    );
  }
}
