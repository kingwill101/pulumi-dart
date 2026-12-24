import 'package:pulumi/pulumi.dart' as pulumi;

/// Required for cards with vertical orientation. The height of the media within a rich card with a vertical layout. For a standalone card with horizontal layout, height is not customizable, and this field is ignored.
enum GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMediaHeight(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  heightUnspecified("HEIGHT_UNSPECIFIED"),
  short("SHORT"),
  medium("MEDIUM"),
  tall("TALL");

  static GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMediaHeight
  fromValue(String value) => switch (value) {
    "HEIGHT_UNSPECIFIED" => .heightUnspecified,
    "SHORT" => .short,
    "MEDIUM" => .medium,
    "TALL" => .tall,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageRbmCardContentRbmMediaHeight value: $value',
    ),
  };
}
