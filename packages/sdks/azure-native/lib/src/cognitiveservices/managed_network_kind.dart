import 'package:pulumi/pulumi.dart' as pulumi;

/// The Kind of the managed network. Users can switch from V1 to V2 for granular access controls, but cannot switch back to V1 once V2 is enabled.
enum ManagedNetworkKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  v1("V1"),
  v2("V2");

  static ManagedNetworkKind fromValue(String value) => switch (value) {
    "V1" => .v1,
    "V2" => .v2,
    _ => throw ArgumentError('Unknown ManagedNetworkKind value: $value'),
  };
}
