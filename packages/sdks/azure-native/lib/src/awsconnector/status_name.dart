import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum StatusName(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  reachability("reachability");

  static StatusName fromValue(String value) => switch (value) {
    "reachability" => .reachability,
    _ => throw ArgumentError('Unknown StatusName value: $value'),
  };
}
