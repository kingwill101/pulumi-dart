// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'justification_justification_type.dart';

/// Justification provides the justification when the state of the assessment if NOT_AFFECTED.
class const Justification({
  /// Additional details on why this justification was chosen.
  final pulumi.Input<String?>? details,

  /// The justification type for this vulnerability.
  final pulumi.Input<JustificationJustificationType?>? justificationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'justificationType':
          ?pulumi.Input.mapOptionalInputValue<
            JustificationJustificationType,
            String
          >(justificationType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      justificationType: pulumi.decodeEnumOptionalInput(
        map['justificationType'],
        JustificationJustificationType.fromValue,
      ),
    );
  }
}
