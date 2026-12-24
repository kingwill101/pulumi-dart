import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies the text matching conditions based on casing. For more detail please refer to the Casing model.
enum Casing(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  insensitive("Insensitive"),
  sensitive("Sensitive");

  static Casing fromValue(String value) => switch (value) {
    "Insensitive" => .insensitive,
    "Sensitive" => .sensitive,
    _ => throw ArgumentError('Unknown Casing value: $value'),
  };
}
