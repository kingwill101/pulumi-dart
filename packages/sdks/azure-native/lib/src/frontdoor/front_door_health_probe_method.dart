import 'package:pulumi/pulumi.dart' as pulumi;

/// Configures which HTTP method to use to probe the backends defined under backendPools.
enum FrontDoorHealthProbeMethod(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  gET("GET"),
  hEAD("HEAD");

  static FrontDoorHealthProbeMethod fromValue(String value) => switch (value) {
    "GET" => .gET,
    "HEAD" => .hEAD,
    _ => throw ArgumentError(
      'Unknown FrontDoorHealthProbeMethod value: $value',
    ),
  };
}
