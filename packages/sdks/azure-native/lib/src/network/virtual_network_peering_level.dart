import 'package:pulumi/pulumi.dart' as pulumi;

/// The peering sync status of the virtual network peering.
enum VirtualNetworkPeeringLevel(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFullyInSync("FullyInSync"),
  valueRemoteNotInSync("RemoteNotInSync"),
  valueLocalNotInSync("LocalNotInSync"),
  valueLocalAndRemoteNotInSync("LocalAndRemoteNotInSync");

  static VirtualNetworkPeeringLevel fromValue(String value) => switch (value) {
    "FullyInSync" => .valueFullyInSync,
    "RemoteNotInSync" => .valueRemoteNotInSync,
    "LocalNotInSync" => .valueLocalNotInSync,
    "LocalAndRemoteNotInSync" => .valueLocalAndRemoteNotInSync,
    _ => throw ArgumentError(
      'Unknown VirtualNetworkPeeringLevel value: $value',
    ),
  };
}
