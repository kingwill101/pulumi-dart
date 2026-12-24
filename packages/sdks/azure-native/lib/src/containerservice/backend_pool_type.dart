import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of the managed inbound Load Balancer BackendPool.
enum BackendPoolType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNodeIPConfiguration("NodeIPConfiguration"),
  valueNodeIP("NodeIP");

  static BackendPoolType fromValue(String value) => switch (value) {
    "NodeIPConfiguration" => .valueNodeIPConfiguration,
    "NodeIP" => .valueNodeIP,
    _ => throw ArgumentError('Unknown BackendPoolType value: $value'),
  };
}
