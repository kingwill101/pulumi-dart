import 'package:pulumi/pulumi.dart' as pulumi;

/// An value that determines where the API Version identifier will be located in a HTTP request.
enum VersioningScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSegment("Segment"),
  valueQuery("Query"),
  valueHeader("Header");

  static VersioningScheme fromValue(String value) => switch (value) {
    "Segment" => .valueSegment,
    "Query" => .valueQuery,
    "Header" => .valueHeader,
    _ => throw ArgumentError('Unknown VersioningScheme value: $value'),
  };
}
