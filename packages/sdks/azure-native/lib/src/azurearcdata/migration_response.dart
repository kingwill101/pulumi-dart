// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_assessment_response.dart';

/// Migration related configuration.
class const MigrationResponse({
  /// Migration assessments related configuration.
  final pulumi.Input<MigrationAssessmentResponse?>? assessment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessment':
          ?pulumi.Input.mapOptionalInputValue<
            MigrationAssessmentResponse,
            Map<String, dynamic>
          >(assessment, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessment: pulumi.decodeOptionalObjectInput(
        map['assessment'],
        MigrationAssessmentResponse.fromMap,
      ),
    );
  }
}
