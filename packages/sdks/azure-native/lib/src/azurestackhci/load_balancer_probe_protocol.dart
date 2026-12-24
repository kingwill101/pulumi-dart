import 'package:pulumi/pulumi.dart' as pulumi;

/// Protocol for this probe: Can be Tcp or Http - Diverges from Azure where Https is also an option
enum LoadBalancerProbeProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  tCP("Tcp"),
  hTTP("Http");

  static LoadBalancerProbeProtocol fromValue(String value) => switch (value) {
    "Tcp" => .tCP,
    "Http" => .hTTP,
    _ => throw ArgumentError('Unknown LoadBalancerProbeProtocol value: $value'),
  };
}
