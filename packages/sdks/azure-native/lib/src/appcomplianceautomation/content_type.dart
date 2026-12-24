import 'package:pulumi/pulumi.dart' as pulumi;

/// content type
enum ContentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  applicationJson("application/json");

  static ContentType fromValue(String value) => switch (value) {
    "application/json" => .applicationJson,
    _ => throw ArgumentError('Unknown ContentType value: $value'),
  };
}
