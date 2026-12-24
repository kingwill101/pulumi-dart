import 'package:pulumi/pulumi.dart' as pulumi;

/// The field indicating if Microsoft provides session ip addresses.
enum SessionAddressProvider(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueMicrosoft("Microsoft"),
  valuePeer("Peer");

  static SessionAddressProvider fromValue(String value) => switch (value) {
    "Microsoft" => .valueMicrosoft,
    "Peer" => .valuePeer,
    _ => throw ArgumentError('Unknown SessionAddressProvider value: $value'),
  };
}
