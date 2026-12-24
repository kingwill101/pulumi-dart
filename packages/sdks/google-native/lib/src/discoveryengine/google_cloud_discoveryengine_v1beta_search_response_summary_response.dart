// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1beta_search_response_summary_safety_attributes_response.dart';

/// Summary of the top N search result specified by the summary spec.
class const GoogleCloudDiscoveryengineV1betaSearchResponseSummaryResponse({
  /// A collection of Safety Attribute categories and their associated confidence scores.
  required final pulumi.Input<
    GoogleCloudDiscoveryengineV1betaSearchResponseSummarySafetyAttributesResponse
  >
  safetyAttributes,

  /// Additional summary-skipped reasons. This provides the reason for ignored cases. If nothing is skipped, this field is not set.
  required final pulumi.Input<List<String>> summarySkippedReasons,

  /// The summary content.
  required final pulumi.Input<String> summaryText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'safetyAttributes':
          pulumi.Input.mapInputValue<
            GoogleCloudDiscoveryengineV1betaSearchResponseSummarySafetyAttributesResponse,
            Map<String, dynamic>
          >(safetyAttributes, (value) => value.toMap()),
      'summarySkippedReasons': summarySkippedReasons,
      'summaryText': summaryText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      safetyAttributes: pulumi.decodeObjectInput(
        map['safetyAttributes'],
        GoogleCloudDiscoveryengineV1betaSearchResponseSummarySafetyAttributesResponse
            .fromMap,
      ),
      summarySkippedReasons: pulumi.decodeInput(
        map['summarySkippedReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      summaryText: pulumi.decodeInput(map['summaryText'], pulumi.decodeString),
    );
  }
}
