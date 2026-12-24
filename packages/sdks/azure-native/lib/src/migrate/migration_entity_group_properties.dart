// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration Entity Group Properties class.
class const MigrationEntityGroupProperties({
  /// Display Name of the Workload.
  required final pulumi.Input<String> applicationDisplayName,

  /// Application id
  required final pulumi.Input<String> applicationId,

  /// Associated Assessment Id
  final pulumi.Input<String?>? associatedAssessmentId,

  /// associated Wave Id
  final pulumi.Input<List<String>?>? associatedWaveIds,

  /// Migration path
  final pulumi.Input<String?>? migrationPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDisplayName': applicationDisplayName,
      'applicationId': applicationId,
      'associatedAssessmentId': ?associatedAssessmentId,
      'associatedWaveIds': ?associatedWaveIds,
      'migrationPath': ?migrationPath,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationDisplayName: pulumi.decodeInput(
        map['applicationDisplayName'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      associatedAssessmentId: pulumi.decodeOptionalInput(
        map['associatedAssessmentId'],
        pulumi.decodeString,
      ),
      associatedWaveIds: pulumi.decodeOptionalInput(
        map['associatedWaveIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      migrationPath: pulumi.decodeOptionalInput(
        map['migrationPath'],
        pulumi.decodeString,
      ),
    );
  }
}
