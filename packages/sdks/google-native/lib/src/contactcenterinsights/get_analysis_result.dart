// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_analysis_result_response.dart';
import 'google_cloud_contactcenterinsights_v1_annotator_selector_response.dart';

/// Result data returned by getAnalysis.
class const GetAnalysisResult({
  /// The result of the analysis, which is populated when the analysis finishes.
  final GoogleCloudContactcenterinsightsV1AnalysisResultResponse?
  analysisResult,

  /// To select the annotators to run and the phrase matchers to use (if any). If not specified, all annotators will be run.
  final GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse?
  annotatorSelector,

  /// The time at which the analysis was created, which occurs when the long-running operation completes.
  final String? createTime,

  /// Immutable. The resource name of the analysis. Format: projects/{project}/locations/{location}/conversations/{conversation}/analyses/{analysis}
  final String? name,

  /// The time at which the analysis was requested.
  final String? requestTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisResult': ?analysisResult?.toMap(),
      'annotatorSelector': ?annotatorSelector?.toMap(),
      'createTime': ?createTime,
      'name': ?name,
      'requestTime': ?requestTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisResult: pulumi.decodeNullableObject(
        map['analysisResult'],
        GoogleCloudContactcenterinsightsV1AnalysisResultResponse.fromMap,
      ),
      annotatorSelector: pulumi.decodeNullableObject(
        map['annotatorSelector'],
        GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse.fromMap,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      requestTime: pulumi.decodeOptional(
        map['requestTime'],
        pulumi.decodeString,
      ),
    );
  }
}
