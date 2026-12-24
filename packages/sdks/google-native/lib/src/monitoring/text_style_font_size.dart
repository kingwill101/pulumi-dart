import 'package:pulumi/pulumi.dart' as pulumi;

/// Font sizes for both the title and content. The title will still be larger relative to the content.
enum TextStyleFontSize(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fontSizeUnspecified("FONT_SIZE_UNSPECIFIED"),
  fsExtraSmall("FS_EXTRA_SMALL"),
  fsSmall("FS_SMALL"),
  fsMedium("FS_MEDIUM"),
  fsLarge("FS_LARGE"),
  fsExtraLarge("FS_EXTRA_LARGE");

  static TextStyleFontSize fromValue(String value) => switch (value) {
    "FONT_SIZE_UNSPECIFIED" => .fontSizeUnspecified,
    "FS_EXTRA_SMALL" => .fsExtraSmall,
    "FS_SMALL" => .fsSmall,
    "FS_MEDIUM" => .fsMedium,
    "FS_LARGE" => .fsLarge,
    "FS_EXTRA_LARGE" => .fsExtraLarge,
    _ => throw ArgumentError('Unknown TextStyleFontSize value: $value'),
  };
}
