// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Justification provides the justification when the state of the assessment if NOT_AFFECTED.
class const JustificationResponseContaineranalysisV1alpha1({
  /// Additional details on why this justification was chosen.
  required final pulumi.Input<String> details,

  /// The justification type for this vulnerability.
  required final pulumi.Input<String> justificationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': details,
      'justificationType': justificationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeInput(map['details'], pulumi.decodeString),
      justificationType: pulumi.decodeInput(
        map['justificationType'],
        pulumi.decodeString,
      ),
    );
  }
}
