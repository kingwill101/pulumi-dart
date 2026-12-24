// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a combination of a group with a preference set.
class const ReportConfigGroupPreferenceSetAssignmentResponseMigrationcenterV1alpha1({
  /// Name of the group.
  required final pulumi.Input<String> group,

  /// Name of the Preference Set.
  required final pulumi.Input<String> preferenceSet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'group': group, 'preferenceSet': preferenceSet};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      group: pulumi.decodeInput(map['group'], pulumi.decodeString),
      preferenceSet: pulumi.decodeInput(
        map['preferenceSet'],
        pulumi.decodeString,
      ),
    );
  }
}
