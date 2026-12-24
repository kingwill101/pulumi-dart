import 'package:pulumi/pulumi.dart' as pulumi;

/// State of instance
enum ActiveState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  active("active"),
  inactive("inactive");

  static ActiveState fromValue(String value) => switch (value) {
    "active" => .active,
    "inactive" => .inactive,
    _ => throw ArgumentError('Unknown ActiveState value: $value'),
  };
}
