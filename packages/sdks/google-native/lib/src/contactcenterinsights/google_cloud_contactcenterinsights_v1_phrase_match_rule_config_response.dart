// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_exact_match_config_response.dart';

/// Configuration information of a phrase match rule.
class const GoogleCloudContactcenterinsightsV1PhraseMatchRuleConfigResponse({
  /// The configuration for the exact match rule.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1ExactMatchConfigResponse
  >
  exactMatchConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatchConfig':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1ExactMatchConfigResponse,
            Map<String, dynamic>
          >(exactMatchConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatchConfig: pulumi.decodeObjectInput(
        map['exactMatchConfig'],
        GoogleCloudContactcenterinsightsV1ExactMatchConfigResponse.fromMap,
      ),
    );
  }
}
