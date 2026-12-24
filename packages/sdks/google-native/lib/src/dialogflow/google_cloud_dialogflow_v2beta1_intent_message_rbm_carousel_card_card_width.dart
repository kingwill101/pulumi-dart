import 'package:pulumi/pulumi.dart' as pulumi;

/// Required. The width of the cards in the carousel.
enum GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardCardWidth(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  cardWidthUnspecified("CARD_WIDTH_UNSPECIFIED"),
  small("SMALL"),
  medium("MEDIUM");

  static GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardCardWidth
  fromValue(String value) => switch (value) {
    "CARD_WIDTH_UNSPECIFIED" => .cardWidthUnspecified,
    "SMALL" => .small,
    "MEDIUM" => .medium,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageRbmCarouselCardCardWidth value: $value',
    ),
  };
}
