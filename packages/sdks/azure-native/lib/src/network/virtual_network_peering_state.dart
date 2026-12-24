import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of the virtual network peering.
enum VirtualNetworkPeeringState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInitiated("Initiated"),
  valueConnected("Connected"),
  valueDisconnected("Disconnected");

  static VirtualNetworkPeeringState fromValue(String value) => switch (value) {
    "Initiated" => .valueInitiated,
    "Connected" => .valueConnected,
    "Disconnected" => .valueDisconnected,
    _ => throw ArgumentError(
      'Unknown VirtualNetworkPeeringState value: $value',
    ),
  };
}
