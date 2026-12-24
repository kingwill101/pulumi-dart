import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. Determines the version of both the default parser to be used when `schema` is not given, as well as the schematized parser used when `schema` is specified. This field is immutable after HL7v2 store creation.
enum ParserConfigVersion(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  parserVersionUnspecified("PARSER_VERSION_UNSPECIFIED"),
  v1("V1"),
  v2("V2"),
  v3("V3");

  static ParserConfigVersion fromValue(String value) => switch (value) {
    "PARSER_VERSION_UNSPECIFIED" => .parserVersionUnspecified,
    "V1" => .v1,
    "V2" => .v2,
    "V3" => .v3,
    _ => throw ArgumentError('Unknown ParserConfigVersion value: $value'),
  };
}
