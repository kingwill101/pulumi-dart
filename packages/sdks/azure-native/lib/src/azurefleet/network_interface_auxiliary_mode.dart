import 'package:pulumi/pulumi.dart' as pulumi;

/// Specifies whether the Auxiliary mode is enabled for the Network Interface
/// resource.
enum NetworkInterfaceAuxiliaryMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  acceleratedConnections("AcceleratedConnections"),
  floating("Floating");

  static NetworkInterfaceAuxiliaryMode fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "AcceleratedConnections" => .acceleratedConnections,
        "Floating" => .floating,
        _ => throw ArgumentError(
          'Unknown NetworkInterfaceAuxiliaryMode value: $value',
        ),
      };
}
