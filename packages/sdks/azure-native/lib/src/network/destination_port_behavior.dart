import 'package:pulumi/pulumi.dart' as pulumi;

/// Destination port behavior.
enum DestinationPortBehavior(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNone("None"),
  valueListenIfAvailable("ListenIfAvailable");

  static DestinationPortBehavior fromValue(String value) => switch (value) {
    "None" => .valueNone,
    "ListenIfAvailable" => .valueListenIfAvailable,
    _ => throw ArgumentError('Unknown DestinationPortBehavior value: $value'),
  };
}
