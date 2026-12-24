// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalysisRuleAnnotatorSelectorSummarizationConfig({
  /// Resource name of the Dialogflow conversation profile.
  /// Format:
  /// projects/{project}/locations/{location}/conversationProfiles/{conversation_profile}
  final pulumi.Input<String?>? conversationProfile,

  /// Default summarization model to be used.
  /// Possible values:
  /// SUMMARIZATION_MODEL_UNSPECIFIED
  /// BASELINE_MODEL
  /// BASELINE_MODEL_V2_0
  /// Possible values are: `BASELINE_MODEL`, `BASELINE_MODEL_V2_0`.
  final pulumi.Input<String?>? summarizationModel,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conversationProfile': ?conversationProfile,
      'summarizationModel': ?summarizationModel,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conversationProfile: pulumi.decodeOptionalInput(
        map['conversationProfile'],
        pulumi.decodeString,
      ),
      summarizationModel: pulumi.decodeOptionalInput(
        map['summarizationModel'],
        pulumi.decodeString,
      ),
    );
  }
}
