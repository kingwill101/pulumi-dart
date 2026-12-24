import 'package:pulumi/pulumi.dart' as pulumi;

/// Export Policy for the BMP Configuration.
enum BmpExportPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  prePolicy("Pre-Policy"),
  postPolicy("Post-Policy"),
  all("All");

  static BmpExportPolicy fromValue(String value) => switch (value) {
    "Pre-Policy" => .prePolicy,
    "Post-Policy" => .postPolicy,
    "All" => .all,
    _ => throw ArgumentError('Unknown BmpExportPolicy value: $value'),
  };
}
