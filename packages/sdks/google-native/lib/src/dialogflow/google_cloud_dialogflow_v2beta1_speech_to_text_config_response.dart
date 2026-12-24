// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures speech transcription for ConversationProfile.
class const GoogleCloudDialogflowV2beta1SpeechToTextConfigResponse({
  /// Which Speech model to select. Select the model best suited to your domain to get best results. If a model is not explicitly specified, then a default model is used. Refer to [Cloud Speech API documentation](https://cloud.google.com/speech-to-text/docs/basics#select-model) for more details.
  required final pulumi.Input<String> model,

  /// The speech model used in speech to text. `SPEECH_MODEL_VARIANT_UNSPECIFIED`, `USE_BEST_AVAILABLE` will be treated as `USE_ENHANCED`. It can be overridden in AnalyzeContentRequest and StreamingAnalyzeContentRequest request. If enhanced model variant is specified and an enhanced version of the specified model for the language does not exist, then it would emit an error.
  required final pulumi.Input<String> speechModelVariant,

  /// Use timeout based endpointing, interpreting endpointer sensitivy as seconds of timeout value.
  required final pulumi.Input<bool> useTimeoutBasedEndpointing,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'model': model,
      'speechModelVariant': speechModelVariant,
      'useTimeoutBasedEndpointing': useTimeoutBasedEndpointing,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      model: pulumi.decodeInput(map['model'], pulumi.decodeString),
      speechModelVariant: pulumi.decodeInput(
        map['speechModelVariant'],
        pulumi.decodeString,
      ),
      useTimeoutBasedEndpointing: pulumi.decodeInput(
        map['useTimeoutBasedEndpointing'],
        pulumi.decodeBool,
      ),
    );
  }
}
