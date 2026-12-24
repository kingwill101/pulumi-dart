// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_discoveryengine_v1alpha_search_response_summary_safety_attributes.dart';
import 'google_cloud_discoveryengine_v1alpha_search_response_summary_summary_skipped_reasons_item.dart';

/// Summary of the top N search result specified by the summary spec.
class const GoogleCloudDiscoveryengineV1alphaSearchResponseSummary({
  /// A collection of Safety Attribute categories and their associated confidence scores.
  final pulumi.Input<
    GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySafetyAttributes?
  >?
  safetyAttributes,

  /// Additional summary-skipped reasons. This provides the reason for ignored cases. If nothing is skipped, this field is not set.
  final pulumi.Input<
    List<
      GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem
    >?
  >?
  summarySkippedReasons,

  /// The summary content.
  final pulumi.Input<String?>? summaryText,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'safetyAttributes':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySafetyAttributes,
            Map<String, dynamic>
          >(safetyAttributes, (value) => value.toMap()),
      'summarySkippedReasons':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem
            >,
            List<String>
          >(
            summarySkippedReasons,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem,
                  String
                >(value, (value) => value.wireValue),
          ),
      'summaryText': ?summaryText,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      safetyAttributes: pulumi.decodeOptionalObjectInput(
        map['safetyAttributes'],
        GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySafetyAttributes
            .fromMap,
      ),
      summarySkippedReasons: pulumi.decodeOptionalInput(
        map['summarySkippedReasons'],
        (value) => pulumi.decodeEnumList(
          value,
          GoogleCloudDiscoveryengineV1alphaSearchResponseSummarySummarySkippedReasonsItem
              .fromValue,
        ),
      ),
      summaryText: pulumi.decodeOptionalInput(
        map['summaryText'],
        pulumi.decodeString,
      ),
    );
  }
}
