import 'package:pulumi/pulumi.dart' as pulumi;

/// External networking mode.
enum ExternalNetworkingMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  loadBalancerOnly("LoadBalancerOnly");

  static ExternalNetworkingMode fromValue(String value) => switch (value) {
    "LoadBalancerOnly" => .loadBalancerOnly,
    _ => throw ArgumentError('Unknown ExternalNetworkingMode value: $value'),
  };
}
