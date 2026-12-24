import 'package:pulumi/pulumi.dart' as pulumi;

/// Supported operations.
enum SupportedOperations(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  notSpecified("NotSpecified"),
  get("Get"),
  delete("Delete");

  static SupportedOperations fromValue(String value) => switch (value) {
    "NotSpecified" => .notSpecified,
    "Get" => .get,
    "Delete" => .delete,
    _ => throw ArgumentError('Unknown SupportedOperations value: $value'),
  };
}
