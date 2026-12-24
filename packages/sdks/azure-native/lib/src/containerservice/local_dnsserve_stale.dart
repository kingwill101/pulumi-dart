import 'package:pulumi/pulumi.dart' as pulumi;

/// Policy for serving stale data. See [cache plugin](https://coredns.io/plugins/cache) for more information.
enum LocalDNSServeStale(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueVerify("Verify"),
  valueImmediate("Immediate"),
  valueDisable("Disable");

  static LocalDNSServeStale fromValue(String value) => switch (value) {
    "Verify" => .valueVerify,
    "Immediate" => .valueImmediate,
    "Disable" => .valueDisable,
    _ => throw ArgumentError('Unknown LocalDNSServeStale value: $value'),
  };
}
