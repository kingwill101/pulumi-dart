// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_annotator_selector_summarization_config_summarization_model.dart';

/// Configuration for summarization.
class const GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfig({
  /// Resource name of the Dialogflow conversation profile. Format: projects/{project}/locations/{location}/conversationProfiles/{conversation_profile}
  final pulumi.Input<String?>? conversationProfile,

  /// Default summarization model to be used.
  final pulumi.Input<
    GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigSummarizationModel?
  >?
  summarizationModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationProfile': ?conversationProfile,
      'summarizationModel':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigSummarizationModel,
            String
          >(summarizationModel, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationProfile: pulumi.decodeOptionalInput(
        map['conversationProfile'],
        pulumi.decodeString,
      ),
      summarizationModel: pulumi.decodeEnumOptionalInput(
        map['summarizationModel'],
        GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigSummarizationModel
            .fromValue,
      ),
    );
  }
}
