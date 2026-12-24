import 'package:pulumi/pulumi.dart' as pulumi;

enum GooglePrivacyDlpV2InspectConfigContentOptionsItem(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  contentUnspecified("CONTENT_UNSPECIFIED"),
  contentText("CONTENT_TEXT"),
  contentImage("CONTENT_IMAGE");

  static GooglePrivacyDlpV2InspectConfigContentOptionsItem fromValue(
    String value,
  ) => switch (value) {
    "CONTENT_UNSPECIFIED" => .contentUnspecified,
    "CONTENT_TEXT" => .contentText,
    "CONTENT_IMAGE" => .contentImage,
    _ => throw ArgumentError(
      'Unknown GooglePrivacyDlpV2InspectConfigContentOptionsItem value: $value',
    ),
  };
}
