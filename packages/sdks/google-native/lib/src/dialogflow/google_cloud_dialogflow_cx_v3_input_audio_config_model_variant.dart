import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Which variant of the Speech model to use.
enum GoogleCloudDialogflowCxV3InputAudioConfigModelVariant(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  speechModelVariantUnspecified("SPEECH_MODEL_VARIANT_UNSPECIFIED"),
  useBestAvailable("USE_BEST_AVAILABLE"),
  useStandard("USE_STANDARD"),
  useEnhanced("USE_ENHANCED");

  static GoogleCloudDialogflowCxV3InputAudioConfigModelVariant fromValue(
    String value,
  ) => switch (value) {
    "SPEECH_MODEL_VARIANT_UNSPECIFIED" => .speechModelVariantUnspecified,
    "USE_BEST_AVAILABLE" => .useBestAvailable,
    "USE_STANDARD" => .useStandard,
    "USE_ENHANCED" => .useEnhanced,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3InputAudioConfigModelVariant value: $value',
    ),
  };
}
