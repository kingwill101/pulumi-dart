import 'package:pulumi/pulumi.dart' as pulumi;

/// The BFD session initialization mode for this BGP peer. If set to ACTIVE, the Cloud Router will initiate the BFD session for this BGP peer. If set to PASSIVE, the Cloud Router will wait for the peer router to initiate the BFD session for this BGP peer. If set to DISABLED, BFD is disabled for this BGP peer. The default is DISABLED.
enum RouterBgpPeerBfdSessionInitializationModeComputeBeta(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  active("ACTIVE"),
  disabled("DISABLED"),
  passive("PASSIVE");

  static RouterBgpPeerBfdSessionInitializationModeComputeBeta fromValue(
    String value,
  ) => switch (value) {
    "ACTIVE" => .active,
    "DISABLED" => .disabled,
    "PASSIVE" => .passive,
    _ => throw ArgumentError(
      'Unknown RouterBgpPeerBfdSessionInitializationModeComputeBeta value: $value',
    ),
  };
}
