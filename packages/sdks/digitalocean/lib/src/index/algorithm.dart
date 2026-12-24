import 'package:pulumi/pulumi.dart' as pulumi;

enum Algorithm(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roundRobin("round_robin"),
  leastConnections("least_connections");

  static Algorithm fromValue(String value) => switch (value) {
    "round_robin" => .roundRobin,
    "least_connections" => .leastConnections,
    _ => throw ArgumentError('Unknown Algorithm value: $value'),
  };
}
