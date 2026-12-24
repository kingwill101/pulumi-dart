import 'package:pulumi/pulumi.dart' as pulumi;

/// Station Connection Mode.
enum StationConnectionMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("Active"),
  passive("Passive");

  static StationConnectionMode fromValue(String value) => switch (value) {
    "Active" => .active,
    "Passive" => .passive,
    _ => throw ArgumentError('Unknown StationConnectionMode value: $value'),
  };
}
