import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingress visibility.
enum Visibility(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valuePrivate("Private"),
  valuePublic("Public");

  static Visibility fromValue(String value) => switch (value) {
    "Private" => .valuePrivate,
    "Public" => .valuePublic,
    _ => throw ArgumentError('Unknown Visibility value: $value'),
  };
}
