// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for summarization.
class const GoogleCloudContactcenterinsightsV1AnnotatorSelectorSummarizationConfigResponse({
  /// Resource name of the Dialogflow conversation profile. Format: projects/{project}/locations/{location}/conversationProfiles/{conversation_profile}
  required final pulumi.Input<String> conversationProfile,

  /// Default summarization model to be used.
  required final pulumi.Input<String> summarizationModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationProfile': conversationProfile,
      'summarizationModel': summarizationModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationProfile: pulumi.decodeInput(
        map['conversationProfile'],
        pulumi.decodeString,
      ),
      summarizationModel: pulumi.decodeInput(
        map['summarizationModel'],
        pulumi.decodeString,
      ),
    );
  }
}
