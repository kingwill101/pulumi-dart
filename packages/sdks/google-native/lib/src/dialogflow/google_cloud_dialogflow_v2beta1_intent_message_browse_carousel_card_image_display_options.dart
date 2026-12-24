import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Settings for displaying the image. Applies to every image in items.
enum GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardImageDisplayOptions(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  imageDisplayOptionsUnspecified("IMAGE_DISPLAY_OPTIONS_UNSPECIFIED"),
  gray("GRAY"),
  white("WHITE"),
  cropped("CROPPED"),
  blurredBackground("BLURRED_BACKGROUND");

  static GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardImageDisplayOptions
  fromValue(String value) => switch (value) {
    "IMAGE_DISPLAY_OPTIONS_UNSPECIFIED" => .imageDisplayOptionsUnspecified,
    "GRAY" => .gray,
    "WHITE" => .white,
    "CROPPED" => .cropped,
    "BLURRED_BACKGROUND" => .blurredBackground,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageBrowseCarouselCardImageDisplayOptions value: $value',
    ),
  };
}
