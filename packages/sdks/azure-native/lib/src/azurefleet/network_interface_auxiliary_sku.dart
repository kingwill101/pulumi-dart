import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the Auxiliary sku is enabled for the Network Interface
/// resource.
enum NetworkInterfaceAuxiliarySku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  a1("A1"),
  a2("A2"),
  a4("A4"),
  a8("A8");

  static NetworkInterfaceAuxiliarySku fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "A1" => .a1,
        "A2" => .a2,
        "A4" => .a4,
        "A8" => .a8,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceAuxiliarySku value: $value',
        ),
      };
}
