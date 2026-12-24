// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'organization_snapshot_recycle_bin_policy_system_rule_standard_snapshot.dart';

class const OrganizationSnapshotRecycleBinPolicySystemRule({
  /// (Required) The identifier for this object. Format specified above.
  required final pulumi.Input<String> name,

  /// (Output)
  /// The rule config for standard snapshots.
  /// Structure is documented below.
  final pulumi.Input<
    List<OrganizationSnapshotRecycleBinPolicySystemRuleStandardSnapshot>?
  >?
  standardSnapshots,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'standardSnapshots':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              OrganizationSnapshotRecycleBinPolicySystemRuleStandardSnapshot
            >,
            List<Map<String, dynamic>>
          >(
            standardSnapshots,
            (value) =>
                pulumi.Input.encodeList<
                  OrganizationSnapshotRecycleBinPolicySystemRuleStandardSnapshot,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      standardSnapshots: pulumi.decodeOptionalInput(
        map['standardSnapshots'],
        (value) => pulumi.decodeObjectList(
          value,
          OrganizationSnapshotRecycleBinPolicySystemRuleStandardSnapshot
              .fromMap,
        ),
      ),
    );
  }
}
