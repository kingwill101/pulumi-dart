import 'package:pulumi/pulumi.dart' as pulumi;

/// Required if orientation is horizontal. Image preview alignment for standalone cards with horizontal layout.
enum GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardThumbnailImageAlignment(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  thumbnailImageAlignmentUnspecified("THUMBNAIL_IMAGE_ALIGNMENT_UNSPECIFIED"),
  left("LEFT"),
  right("RIGHT");

  static GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardThumbnailImageAlignment
  fromValue(String value) => switch (value) {
    "THUMBNAIL_IMAGE_ALIGNMENT_UNSPECIFIED" =>
      .thumbnailImageAlignmentUnspecified,
    "LEFT" => .left,
    "RIGHT" => .right,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDialogflowV2beta1IntentMessageRbmStandaloneCardThumbnailImageAlignment value: $value',
    ),
  };
}
