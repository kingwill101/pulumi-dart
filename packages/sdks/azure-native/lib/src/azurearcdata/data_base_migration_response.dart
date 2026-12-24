// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_base_migration_assessment_response.dart';

/// Migration related configuration.
class const DataBaseMigrationResponse({
  /// Migration assessments related configuration.
  final pulumi.Input<DataBaseMigrationAssessmentResponse?>? assessment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessment':
          ?pulumi.Input.mapOptionalInputValue<
            DataBaseMigrationAssessmentResponse,
            Map<String, dynamic>
          >(assessment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessment: pulumi.decodeOptionalObjectInput(
        map['assessment'],
        DataBaseMigrationAssessmentResponse.fromMap,
      ),
    );
  }
}
