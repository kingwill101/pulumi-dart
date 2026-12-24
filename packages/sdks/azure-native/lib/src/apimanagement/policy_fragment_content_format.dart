import 'package:pulumi/pulumi.dart' as pulumi;

/// Format of the policy fragment content.
enum PolicyFragmentContentFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueXml("xml"),
  valueRawxml("rawxml");

  static PolicyFragmentContentFormat fromValue(String value) => switch (value) {
    "xml" => .valueXml,
    "rawxml" => .valueRawxml,
    _ => throw ArgumentError(
      'Unknown PolicyFragmentContentFormat value: $value',
    ),
  };
}
