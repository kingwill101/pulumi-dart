import 'package:pulumi/pulumi.dart' as pulumi;

/// Methodology used to route traffic to the application's deployments.
enum TrafficRoutingProtocol(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  fixedRatio("FixedRatio");

  static TrafficRoutingProtocol fromValue(String value) => switch (value) {
    "FixedRatio" => .fixedRatio,
    _ => throw ArgumentError('Unknown TrafficRoutingProtocol value: $value'),
  };
}
