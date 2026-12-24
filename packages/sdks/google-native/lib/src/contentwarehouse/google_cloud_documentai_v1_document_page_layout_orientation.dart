import 'package:pulumi/pulumi.dart' as pulumi;

/// Detected orientation for the Layout.
enum GoogleCloudDocumentaiV1DocumentPageLayoutOrientation(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  orientationUnspecified("ORIENTATION_UNSPECIFIED"),
  pageUp("PAGE_UP"),
  pageRight("PAGE_RIGHT"),
  pageDown("PAGE_DOWN"),
  pageLeft("PAGE_LEFT");

  static GoogleCloudDocumentaiV1DocumentPageLayoutOrientation fromValue(
    String value,
  ) => switch (value) {
    "ORIENTATION_UNSPECIFIED" => .orientationUnspecified,
    "PAGE_UP" => .pageUp,
    "PAGE_RIGHT" => .pageRight,
    "PAGE_DOWN" => .pageDown,
    "PAGE_LEFT" => .pageLeft,
    _ => throw ArgumentError(
      'Unknown GoogleCloudDocumentaiV1DocumentPageLayoutOrientation value: $value',
    ),
  };
}
