import 'package:pulumi/pulumi.dart' as pulumi;

/// Auxiliary sku of Network Interface resource.
enum NetworkInterfaceAuxiliarySku(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueA1("A1"),
  valueA2("A2"),
  valueA4("A4"),
  valueA8("A8");

  static NetworkInterfaceAuxiliarySku fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "A1" => .valueA1,
        "A2" => .valueA2,
        "A4" => .valueA4,
        "A8" => .valueA8,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceAuxiliarySku value: $value',
        ),
      };
}
