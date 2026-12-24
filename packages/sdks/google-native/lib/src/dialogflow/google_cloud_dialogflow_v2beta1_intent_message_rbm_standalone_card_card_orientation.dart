import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. Orientation of the card.
enum GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardCardOrientation(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  cardOrientationUnspecified("CARD_ORIENTATION_UNSPECIFIED"),
  horizontal("HORIZONTAL"),
  vertical("VERTICAL");

  static GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardCardOrientation
  fromValue(String value) => switch (value) {
    "CARD_ORIENTATION_UNSPECIFIED" => .cardOrientationUnspecified,
    "HORIZONTAL" => .horizontal,
    "VERTICAL" => .vertical,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardCardOrientation value: $value',
    ),
  };
}
