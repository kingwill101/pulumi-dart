import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum HttpTokensState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  optional("optional"),
  required("required");

  static HttpTokensState fromValue(String value) => switch (value) {
    "optional" => .optional,
    "required" => .required,
    _ => throw ArgumentError('Unknown HttpTokensState value: $value'),
  };
}
