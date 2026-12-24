// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_analysis_result_call_analysis_metadata_response.dart';

/// The result of an analysis.
class const GoogleCloudContactcenterinsightsV1AnalysisResultResponse({
  /// Call-specific metadata created by the analysis.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnalysisResultCallAnalysisMetadataResponse
  >
  callAnalysisMetadata,

  /// The time at which the analysis ended.
  required final pulumi.Input<String> endTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'callAnalysisMetadata':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1AnalysisResultCallAnalysisMetadataResponse,
            Map<String, dynamic>
          >(callAnalysisMetadata, (value) => value.toMap()),
      'endTime': endTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      callAnalysisMetadata: pulumi.decodeObjectInput(
        map['callAnalysisMetadata'],
        GoogleCloudContactcenterinsightsV1AnalysisResultCallAnalysisMetadataResponse
            .fromMap,
      ),
      endTime: pulumi.decodeInput(map['endTime'], pulumi.decodeString),
    );
  }
}
