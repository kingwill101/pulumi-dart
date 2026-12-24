import 'package:pulumi/pulumi.dart' as pulumi;

/// The field that is set in the API proto.
enum IdentifierHelperField(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  identifierHelperFieldUnspecified("IDENTIFIER_HELPER_FIELD_UNSPECIFIED"),
  genericUri("GENERIC_URI");

  static IdentifierHelperField fromValue(String value) => switch (value) {
    "IDENTIFIER_HELPER_FIELD_UNSPECIFIED" => .identifierHelperFieldUnspecified,
    "GENERIC_URI" => .genericUri,
    _ => throw ArgumentError('Unknown IdentifierHelperField value: $value'),
  };
}
