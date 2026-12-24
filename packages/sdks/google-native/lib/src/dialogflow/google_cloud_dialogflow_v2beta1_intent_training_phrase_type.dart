import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The type of the training phrase.
enum GoogleCloudDialogflowV2beta1IntentTrainingPhraseType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  typeUnspecified("TYPE_UNSPECIFIED"),
  example("EXAMPLE"),
  template("TEMPLATE");

  static GoogleCloudDialogflowV2beta1IntentTrainingPhraseType fromValue(
    String value,
  ) => switch (value) {
    "TYPE_UNSPECIFIED" => .typeUnspecified,
    "EXAMPLE" => .example,
    "TEMPLATE" => .template,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentTrainingPhraseType value: $value',
    ),
  };
}
