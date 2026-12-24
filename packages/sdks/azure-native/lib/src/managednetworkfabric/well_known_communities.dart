import 'package:pulumi/pulumi.dart' as pulumi;

/// `Internet` - Advertise routes to internet community.
/// `LocalAS` - Advertise routes to only localAS peers.
/// `NoAdvertise` - Don't advertise routes to any peer.
/// `NoExport` - Don't export to next AS.
/// `GShut` - Graceful Shutdown (GSHUT) withdraw routes before terminating BGP connection.
enum WellKnownCommunities(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueInternet("Internet"),
  valueLocalAS("LocalAS"),
  valueNoAdvertise("NoAdvertise"),
  valueNoExport("NoExport"),
  valueGShut("GShut");

  static WellKnownCommunities fromValue(String value) => switch (value) {
    "Internet" => .valueInternet,
    "LocalAS" => .valueLocalAS,
    "NoAdvertise" => .valueNoAdvertise,
    "NoExport" => .valueNoExport,
    "GShut" => .valueGShut,
    _ => throw ArgumentError('Unknown WellKnownCommunities value: $value'),
  };
}
