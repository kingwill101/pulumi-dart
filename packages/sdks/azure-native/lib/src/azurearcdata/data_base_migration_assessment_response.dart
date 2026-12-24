// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_base_migration_assessment_response_database_assessments.dart';
import 'target_readiness_response.dart';

/// The migration assessment related configuration.
class const DataBaseMigrationAssessmentResponse({
  /// The time when Migration Assessment Report upload was last performed.
  required final pulumi.Input<String> assessmentUploadTime,

  /// Issues and warnings impacting the migration of Database to particular Azure Migration Target.
  required final pulumi.Input<
    List<DataBaseMigrationAssessmentResponseDatabaseAssessments>
  >
  databaseAssessments,

  /// The target readiness for migration for this database.
  required final pulumi.Input<TargetReadinessResponse> targetReadiness,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentUploadTime': assessmentUploadTime,
      'databaseAssessments':
          pulumi.Input.mapInputValue<
            List<DataBaseMigrationAssessmentResponseDatabaseAssessments>,
            List<Map<String, dynamic>>
          >(
            databaseAssessments,
            (value) =>
                pulumi.Input.encodeList<
                  DataBaseMigrationAssessmentResponseDatabaseAssessments,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetReadiness':
          pulumi.Input.mapInputValue<
            TargetReadinessResponse,
            Map<String, dynamic>
          >(targetReadiness, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentUploadTime: pulumi.decodeInput(
        map['assessmentUploadTime'],
        pulumi.decodeString,
      ),
      databaseAssessments: pulumi.decodeInput(
        map['databaseAssessments'],
        (value) => pulumi.decodeObjectList(
          value,
          DataBaseMigrationAssessmentResponseDatabaseAssessments.fromMap,
        ),
      ),
      targetReadiness: pulumi.decodeObjectInput(
        map['targetReadiness'],
        TargetReadinessResponse.fromMap,
      ),
    );
  }
}
