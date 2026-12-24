import 'package:pulumi/pulumi.dart' as pulumi;

/// The mode of operation for runtime protection.
enum ClusterUpdateStrategyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueRack("Rack"),
  valuePauseAfterRack("PauseAfterRack");

  static ClusterUpdateStrategyType fromValue(String value) => switch (value) {
    "Rack" => .valueRack,
    "PauseAfterRack" => .valuePauseAfterRack,
    _ => throw ArgumentError('Unknown ClusterUpdateStrategyType value: $value'),
  };
}
