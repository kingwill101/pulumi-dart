import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the type of NLU model.
enum GoogleCloudDialogflowCxV3beta1NluSettingsModelType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  modelTypeUnspecified("MODEL_TYPE_UNSPECIFIED"),
  modelTypeStandard("MODEL_TYPE_STANDARD"),
  modelTypeAdvanced("MODEL_TYPE_ADVANCED");

  static GoogleCloudDialogflowCxV3beta1NluSettingsModelType fromValue(
    String value,
  ) => switch (value) {
    "MODEL_TYPE_UNSPECIFIED" => .modelTypeUnspecified,
    "MODEL_TYPE_STANDARD" => .modelTypeStandard,
    "MODEL_TYPE_ADVANCED" => .modelTypeAdvanced,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowCxV3beta1NluSettingsModelType value: $value',
    ),
  };
}
