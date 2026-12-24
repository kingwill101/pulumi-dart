import 'package:pulumi/pulumi.dart' as pulumi;

/// Encapsulation method on physical ports.
enum ExpressRoutePortsEncapsulation(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDot1Q("Dot1Q"),
  valueQinQ("QinQ");

  static ExpressRoutePortsEncapsulation fromValue(String value) =>
      switch (value) {
        "Dot1Q" => .valueDot1Q,
        "QinQ" => .valueQinQ,
        _ => throw ArgumentError(
          'Unknown ExpressRoutePortsEncapsulation value: $value',
        ),
      };
}
