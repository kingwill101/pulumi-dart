import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates the category (image, audio, video etc.) of the original content.
enum DocumentContentCategory(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  contentCategoryUnspecified("CONTENT_CATEGORY_UNSPECIFIED"),
  contentCategoryImage("CONTENT_CATEGORY_IMAGE"),
  contentCategoryAudio("CONTENT_CATEGORY_AUDIO"),
  contentCategoryVideo("CONTENT_CATEGORY_VIDEO");

  static DocumentContentCategory fromValue(String value) => switch (value) {
    "CONTENT_CATEGORY_UNSPECIFIED" => .contentCategoryUnspecified,
    "CONTENT_CATEGORY_IMAGE" => .contentCategoryImage,
    "CONTENT_CATEGORY_AUDIO" => .contentCategoryAudio,
    "CONTENT_CATEGORY_VIDEO" => .contentCategoryVideo,
    _ => throw ArgumentError('Unknown DocumentContentCategory value: $value'),
  };
}
