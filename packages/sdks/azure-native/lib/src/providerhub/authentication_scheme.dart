import 'package:pulumi/pulumi.dart' as pulumi;

/// The authentication scheme.
enum AuthenticationScheme(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  poP("PoP"),
  bearer("Bearer");

  static AuthenticationScheme fromValue(String value) => switch (value) {
    "PoP" => .poP,
    "Bearer" => .bearer,
    _ => throw ArgumentError('Unknown AuthenticationScheme value: $value'),
  };
}
