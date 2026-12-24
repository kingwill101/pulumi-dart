// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'justification_justification_type_containeranalysis_v1beta1.dart';

/// Justification provides the justification when the state of the assessment if NOT_AFFECTED.
class const JustificationContaineranalysisV1beta1({
  /// Additional details on why this justification was chosen.
  final pulumi.Input<String?>? details,

  /// The justification type for this vulnerability.
  final pulumi.Input<JustificationJustificationTypeContaineranalysisV1beta1?>?
  justificationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'details': ?details,
      'justificationType':
          ?pulumi.Input.mapOptionalInputValue<
            JustificationJustificationTypeContaineranalysisV1beta1,
            String
          >(justificationType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      details: pulumi.decodeOptionalInput(map['details'], pulumi.decodeString),
      justificationType: pulumi.decodeEnumOptionalInput(
        map['justificationType'],
        JustificationJustificationTypeContaineranalysisV1beta1.fromValue,
      ),
    );
  }
}
