// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_phrase_match_rule_config_response.dart';

/// The data for a phrase match rule.
class const GoogleCloudContactcenterinsightsV1PhraseMatchRuleResponse({
  /// Provides additional information about the rule that specifies how to apply the rule.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1PhraseMatchRuleConfigResponse
  >
  config,

  /// Specifies whether the phrase must be missing from the transcript segment or present in the transcript segment.
  required final pulumi.Input<bool> negated,

  /// The phrase to be matched.
  required final pulumi.Input<String> query,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'config':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1PhraseMatchRuleConfigResponse,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'negated': negated,
      'query': query,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      config: pulumi.decodeObjectInput(
        map['config'],
        GoogleCloudContactcenterinsightsV1PhraseMatchRuleConfigResponse.fromMap,
      ),
      negated: pulumi.decodeInput(map['negated'], pulumi.decodeBool),
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
    );
  }
}
