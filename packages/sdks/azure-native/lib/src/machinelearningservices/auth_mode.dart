import 'package:pulumi/pulumi.dart' as pulumi;

/// [Required] Authentication mode for the endpoint.
enum AuthMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueAAD("AAD");

  static AuthMode fromValue(String value) => switch (value) {
    "AAD" => .valueAAD,
    _ => throw ArgumentError('Unknown AuthMode value: $value'),
  };
}
