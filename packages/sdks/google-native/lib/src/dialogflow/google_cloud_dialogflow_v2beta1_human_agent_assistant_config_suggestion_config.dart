// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_human_agent_assistant_config_suggestion_feature_config.dart';

/// Detail human agent assistant config.
class const GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionConfig({
  /// Configuration of different suggestion features. One feature can have only one config.
  final pulumi.Input<
    List<
      GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionFeatureConfig
    >?
  >?
  featureConfigs,

  /// If `group_suggestion_responses` is false, and there are multiple `feature_configs` in `event based suggestion` or StreamingAnalyzeContent, we will try to deliver suggestions to customers as soon as we get new suggestion. Different type of suggestions based on the same context will be in separate Pub/Sub event or `StreamingAnalyzeContentResponse`. If `group_suggestion_responses` set to true. All the suggestions to the same participant based on the same context will be grouped into a single Pub/Sub event or StreamingAnalyzeContentResponse.
  final pulumi.Input<bool?>? groupSuggestionResponses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionFeatureConfig
            >,
            List<Map<String, dynamic>>
          >(
            featureConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionFeatureConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupSuggestionResponses': ?groupSuggestionResponses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureConfigs: pulumi.decodeOptionalInput(
        map['featureConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1HumanAgentAssistantConfigSuggestionFeatureConfig
              .fromMap,
        ),
      ),
      groupSuggestionResponses: pulumi.decodeOptionalInput(
        map['groupSuggestionResponses'],
        pulumi.decodeBool,
      ),
    );
  }
}
