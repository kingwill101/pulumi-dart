import 'package:pulumi/pulumi.dart' as pulumi;

/// Format of the policyContent.
enum PolicyContentFormat(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueXml("xml"),
  valueXmlLink("xml-link"),
  valueRawxml("rawxml"),
  valueRawxmlLink("rawxml-link");

  static PolicyContentFormat fromValue(String value) => switch (value) {
    "xml" => .valueXml,
    "xml-link" => .valueXmlLink,
    "rawxml" => .valueRawxml,
    "rawxml-link" => .valueRawxmlLink,
    _ => throw ArgumentError('Unknown PolicyContentFormat value: $value'),
  };
}
