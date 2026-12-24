import 'package:pulumi/pulumi.dart' as pulumi;

/// Ingress policy for the network.
enum PolicyRule(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDenyAll("DenyAll"),
  valueAllowAll("AllowAll"),
  valueAllowSameNamespace("AllowSameNamespace");

  static PolicyRule fromValue(String value) => switch (value) {
    "DenyAll" => .valueDenyAll,
    "AllowAll" => .valueAllowAll,
    "AllowSameNamespace" => .valueAllowSameNamespace,
    _ => throw ArgumentError('Unknown PolicyRule value: $value'),
  };
}
