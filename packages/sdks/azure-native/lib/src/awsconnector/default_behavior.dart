import 'package:pulumi/pulumi.dart' as pulumi;

/// Default handling for logs that don't match any of the specified filtering conditions.
enum DefaultBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  dROP("DROP"),
  kEEP("KEEP");

  static DefaultBehavior fromValue(String value) => switch (value) {
    "DROP" => .dROP,
    "KEEP" => .kEEP,
    _ => throw ArgumentError('Unknown DefaultBehavior value: $value'),
  };
}
