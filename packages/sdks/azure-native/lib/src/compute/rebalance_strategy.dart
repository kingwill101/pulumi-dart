import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of rebalance strategy that will be used for rebalancing virtual machines in the scale set across availability zones. Default and only supported value for now is Recreate.
enum RebalanceStrategy(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  recreate("Recreate");

  static RebalanceStrategy fromValue(String value) => switch (value) {
    "Recreate" => .recreate,
    _ => throw ArgumentError('Unknown RebalanceStrategy value: $value'),
  };
}
