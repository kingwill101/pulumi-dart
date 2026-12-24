// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_human_agent_assistant_config_suggestion_feature_config_response.dart';

/// Detail human agent assistant config.
class const GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionConfigResponse({
  /// Configuration of different suggestion features. One feature can have only one config.
  required final pulumi.Input<
    List<
      GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionFeatureConfigResponse
    >
  >
  featureConfigs,

  /// If `group_suggestion_responses` is false, and there are multiple `feature_configs` in `event based suggestion` or StreamingAnalyzeContent, we will try to deliver suggestions to customers as soon as we get new suggestion. Different type of suggestions based on the same context will be in separate Pub/Sub event or `StreamingAnalyzeContentResponse`. If `group_suggestion_responses` set to true. All the suggestions to the same participant based on the same context will be grouped into a single Pub/Sub event or StreamingAnalyzeContentResponse.
  required final pulumi.Input<bool> groupSuggestionResponses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'featureConfigs':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionFeatureConfigResponse
            >,
            List<Map<String, dynamic>>
          >(
            featureConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionFeatureConfigResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'groupSuggestionResponses': groupSuggestionResponses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      featureConfigs: pulumi.decodeInput(
        map['featureConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2HumanAgentAssistantConfigSuggestionFeatureConfigResponse
              .fromMap,
        ),
      ),
      groupSuggestionResponses: pulumi.decodeInput(
        map['groupSuggestionResponses'],
        pulumi.decodeBool,
      ),
    );
  }
}
