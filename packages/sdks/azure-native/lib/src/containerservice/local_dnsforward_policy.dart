import 'package:pulumi/pulumi.dart' as pulumi;

/// Forward policy for selecting upstream DNS server. See [forward plugin](https://coredns.io/plugins/forward) for more information.
enum LocalDNSForwardPolicy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSequential("Sequential"),
  valueRoundRobin("RoundRobin"),
  valueRandom("Random");

  static LocalDNSForwardPolicy fromValue(String value) => switch (value) {
    "Sequential" => .valueSequential,
    "RoundRobin" => .valueRoundRobin,
    "Random" => .valueRandom,
    _ => throw ArgumentError('Unknown LocalDNSForwardPolicy value: $value'),
  };
}
