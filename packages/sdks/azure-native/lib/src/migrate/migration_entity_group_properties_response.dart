// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Migration Entity Group Properties class.
class const MigrationEntityGroupPropertiesResponse({
  /// Display Name of the Workload.
  required final pulumi.Input<String> applicationDisplayName,

  /// Application id
  required final pulumi.Input<String> applicationId,

  /// Associated Assessment Id
  final pulumi.Input<String?>? associatedAssessmentId,

  /// associated Wave Id
  final pulumi.Input<List<String>?>? associatedWaveIds,

  /// Execution Start Date
  required final pulumi.Input<String> executionStartDate,

  /// Migration Entity Group Status
  required final pulumi.Input<String> executionStatus,

  /// Migration path
  final pulumi.Input<String?>? migrationPath,

  /// The status of the last operation.
  required final pulumi.Input<String> provisioningState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationDisplayName': applicationDisplayName,
      'applicationId': applicationId,
      'associatedAssessmentId': ?associatedAssessmentId,
      'associatedWaveIds': ?associatedWaveIds,
      'executionStartDate': executionStartDate,
      'executionStatus': executionStatus,
      'migrationPath': ?migrationPath,
      'provisioningState': provisioningState,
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
      executionStartDate: pulumi.decodeInput(
        map['executionStartDate'],
        pulumi.decodeString,
      ),
      executionStatus: pulumi.decodeInput(
        map['executionStatus'],
        pulumi.decodeString,
      ),
      migrationPath: pulumi.decodeOptionalInput(
        map['migrationPath'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
