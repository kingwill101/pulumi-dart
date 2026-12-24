// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_exact_match_config.dart';

/// Configuration information of a phrase match rule.
class const GoogleCloudContactcenterinsightsV1PhraseMatchRuleConfig({
  /// The configuration for the exact match rule.
  final pulumi.Input<GoogleCloudContactcenterinsightsV1ExactMatchConfig?>?
  exactMatchConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'exactMatchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1ExactMatchConfig,
            Map<String, dynamic>
          >(exactMatchConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      exactMatchConfig: pulumi.decodeOptionalObjectInput(
        map['exactMatchConfig'],
        GoogleCloudContactcenterinsightsV1ExactMatchConfig.fromMap,
      ),
    );
  }
}
