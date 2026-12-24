// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'migration_assessment_response_server_assessments.dart';
import 'sku_recommendation_results_response.dart';

/// The migration assessment related configuration.
class const MigrationAssessmentResponse({
  /// The time when Migration Assessment Report upload was last performed.
  required final pulumi.Input<String> assessmentUploadTime,

  /// Indicates if migration assessment is enabled for this SQL Server instance.
  final pulumi.Input<bool?>? enabled,

  /// Issues and warnings impacting the migration of SQL Server instance to particular Azure Migration Target.
  required final pulumi.Input<
    List<MigrationAssessmentResponseServerAssessments>
  >
  serverAssessments,

  /// SKU Recommendation results for Azure migration targets for SQL Server.
  required final pulumi.Input<SkuRecommendationResultsResponse>
  skuRecommendationResults,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assessmentUploadTime': assessmentUploadTime,
      'enabled': ?enabled,
      'serverAssessments':
          pulumi.Input.mapInputValue<
            List<MigrationAssessmentResponseServerAssessments>,
            List<Map<String, dynamic>>
          >(
            serverAssessments,
            (value) =>
                pulumi.Input.encodeList<
                  MigrationAssessmentResponseServerAssessments,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'skuRecommendationResults':
          pulumi.Input.mapInputValue<
            SkuRecommendationResultsResponse,
            Map<String, dynamic>
          >(skuRecommendationResults, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assessmentUploadTime: pulumi.decodeInput(
        map['assessmentUploadTime'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      serverAssessments: pulumi.decodeInput(
        map['serverAssessments'],
        (value) => pulumi.decodeObjectList(
          value,
          MigrationAssessmentResponseServerAssessments.fromMap,
        ),
      ),
      skuRecommendationResults: pulumi.decodeObjectInput(
        map['skuRecommendationResults'],
        SkuRecommendationResultsResponse.fromMap,
      ),
    );
  }
}
