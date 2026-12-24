// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Criteria specific to the AlertPolicys that this Snooze applies to. The Snooze will suppress alerts that come from one of the AlertPolicys whose names are supplied.
class const CriteriaResponse({
  /// The specific AlertPolicy names for the alert that should be snoozed. The format is: projects/[PROJECT_ID_OR_NUMBER]/alertPolicies/[POLICY_ID] There is a limit of 16 policies per snooze. This limit is checked during snooze creation.
  required final pulumi.Input<List<String>> policies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policies': policies};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policies: pulumi.decodeInput(
        map['policies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
