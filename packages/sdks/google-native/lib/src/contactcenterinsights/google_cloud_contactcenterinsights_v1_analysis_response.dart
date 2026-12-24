// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_analysis_result_response.dart';
import 'google_cloud_contactcenterinsights_v1_annotator_selector_response.dart';

/// The analysis resource.
class const GoogleCloudContactcenterinsightsV1AnalysisResponse({
  /// The result of the analysis, which is populated when the analysis finishes.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnalysisResultResponse
  >
  analysisResult,

  /// To select the annotators to run and the phrase matchers to use (if any). If not specified, all annotators will be run.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse
  >
  annotatorSelector,

  /// The time at which the analysis was created, which occurs when the long-running operation completes.
  required final pulumi.Input<String> createTime,

  /// Immutable. The resource name of the analysis. Format: projects/{project}/locations/{location}/conversations/{conversation}/analyses/{analysis}
  required final pulumi.Input<String> name,

  /// The time at which the analysis was requested.
  required final pulumi.Input<String> requestTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analysisResult':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnalysisResultResponse,
            Map<String, dynamic>
          >(analysisResult, (value) => value.toMap()),
      'annotatorSelector':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse,
            Map<String, dynamic>
          >(annotatorSelector, (value) => value.toMap()),
      'createTime': createTime,
      'name': name,
      'requestTime': requestTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analysisResult: pulumi.decodeObjectInput(
        map['analysisResult'],
        GoogleCloudContactcenterinsightsV1AnalysisResultResponse.fromMap,
      ),
      annotatorSelector: pulumi.decodeObjectInput(
        map['annotatorSelector'],
        GoogleCloudContactcenterinsightsV1AnnotatorSelectorResponse.fromMap,
      ),
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requestTime: pulumi.decodeInput(map['requestTime'], pulumi.decodeString),
    );
  }
}
