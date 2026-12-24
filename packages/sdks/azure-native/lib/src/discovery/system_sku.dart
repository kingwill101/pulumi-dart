import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU to use for the system node pool.
enum SystemSku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  standardD4sV6("Standard_D4s_v6"),
  standardD4sV5("Standard_D4s_v5"),
  standardD4sV4("Standard_D4s_v4");

  static SystemSku fromValue(String value) => switch (value) {
    "Standard_D4s_v6" => .standardD4sV6,
    "Standard_D4s_v5" => .standardD4sV5,
    "Standard_D4s_v4" => .standardD4sV4,
    _ => throw ArgumentError('Unknown SystemSku value: $value'),
  };
}
