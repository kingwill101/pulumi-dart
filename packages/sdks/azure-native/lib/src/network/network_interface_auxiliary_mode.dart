import 'package:pulumi/pulumi.dart' as pulumi;

/// Auxiliary mode of Network Interface resource.
enum NetworkInterfaceAuxiliaryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueMaxConnections("MaxConnections"),
  valueFloating("Floating"),
  valueAcceleratedConnections("AcceleratedConnections");

  static NetworkInterfaceAuxiliaryMode fromValue(String value) =>
      switch (value) {
        "None" => .valueNone,
        "MaxConnections" => .valueMaxConnections,
        "Floating" => .valueFloating,
        "AcceleratedConnections" => .valueAcceleratedConnections,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceAuxiliaryMode value: $value',
        ),
      };
}
