import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates NLU model training mode.
enum GoogleCloudDialogflowCxV3beta1NluSettingsModelTrainingMode(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modelTrainingModeUnspecified("MODEL_TRAINING_MODE_UNSPECIFIED"),
  modelTrainingModeAutomatic("MODEL_TRAINING_MODE_AUTOMATIC"),
  modelTrainingModeManual("MODEL_TRAINING_MODE_MANUAL");

  static GoogleCloudDialogflowCxV3beta1NluSettingsModelTrainingMode fromValue(
    String value,
  ) => switch (value) {
    "MODEL_TRAINING_MODE_UNSPECIFIED" => .modelTrainingModeUnspecified,
    "MODEL_TRAINING_MODE_AUTOMATIC" => .modelTrainingModeAutomatic,
    "MODEL_TRAINING_MODE_MANUAL" => .modelTrainingModeManual,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1NluSettingsModelTrainingMode value: $value',
    ),
  };
}
