import 'package:pulumi/pulumi.dart' as pulumi;

/// The speech model used in speech to text. `SPEECH_MODEL_VARIANT_UNSPECIFIED`, `USE_BEST_AVAILABLE` will be treated as `USE_ENHANCED`. It can be overridden in AnalyzeContentRequest and StreamingAnalyzeContentRequest request. If enhanced model variant is specified and an enhanced version of the specified model for the language does not exist, then it would emit an error.
enum GoogleCloudDialogflowV2beta1SpeechToTextConfigSpeechModelVariant(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  speechModelVariantUnspecified("SPEECH_MODEL_VARIANT_UNSPECIFIED"),
  useBestAvailable("USE_BEST_AVAILABLE"),
  useStandard("USE_STANDARD"),
  useEnhanced("USE_ENHANCED");

  static GoogleCloudDialogflowV2beta1SpeechToTextConfigSpeechModelVariant
  fromValue(String value) => switch (value) {
    "SPEECH_MODEL_VARIANT_UNSPECIFIED" => .speechModelVariantUnspecified,
    "USE_BEST_AVAILABLE" => .useBestAvailable,
    "USE_STANDARD" => .useStandard,
    "USE_ENHANCED" => .useEnhanced,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1SpeechToTextConfigSpeechModelVariant value: $value',
    ),
  };
}
