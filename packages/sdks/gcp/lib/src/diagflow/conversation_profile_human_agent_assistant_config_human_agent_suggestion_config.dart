// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'conversation_profile_human_agent_assistant_config_human_agent_suggestion_config_feature_config.dart';

class const ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfig({
  /// When disableHighLatencyFeaturesSyncDelivery is true and using the AnalyzeContent API, we will not deliver the responses from high latency features in the API response. The humanAgentAssistantConfig.notification_config must be configured and enableEventBasedSuggestion must be set to true to receive the responses from high latency features in Pub/Sub. High latency feature(s): KNOWLEDGE_ASSIST
  final pulumi.Input<bool?>? disableHighLatencyFeaturesSyncDelivery,

  /// Configuration of different suggestion features. One feature can have only one config.
  /// Structure is documented below.
  final pulumi.Input<
    List<
      ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfig
    >?
  >?
  featureConfigs,

  /// List of various generator resource names used in the conversation profile.
  final pulumi.Input<List<String>?>? generators,

  /// If groupSuggestionResponses is false, and there are multiple featureConfigs in event based suggestion or StreamingAnalyzeContent, we will try to deliver suggestions to customers as soon as we get new suggestion. Different type of suggestions based on the same context will be in separate Pub/Sub event or StreamingAnalyzeContentResponse.
  /// If groupSuggestionResponses set to true. All the suggestions to the same participant based on the same context will be grouped into a single Pub/Sub event or StreamingAnalyzeContentResponse.
  final pulumi.Input<bool?>? groupSuggestionResponses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableHighLatencyFeaturesSyncDelivery':
          ?disableHighLatencyFeaturesSyncDelivery,
      'featureConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfig
            >,
            List<Map<String, dynamic>>
          >(
            featureConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'generators': ?generators,
      'groupSuggestionResponses': ?groupSuggestionResponses,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableHighLatencyFeaturesSyncDelivery: pulumi.decodeOptionalInput(
        map['disableHighLatencyFeaturesSyncDelivery'],
        pulumi.decodeBool,
      ),
      featureConfigs: pulumi.decodeOptionalInput(
        map['featureConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ConversationProfileHumanAgentAssistantConfigHumanAgentSuggestionConfigFeatureConfig
              .fromMap,
        ),
      ),
      generators: pulumi.decodeOptionalInput(
        map['generators'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      groupSuggestionResponses: pulumi.decodeOptionalInput(
        map['groupSuggestionResponses'],
        pulumi.decodeBool,
      ),
    );
  }
}
