import 'package:pulumi/pulumi.dart' as pulumi;

enum TriggersWhen(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreated("Created"),
  valueUpdated("Updated");

  static TriggersWhen fromValue(String value) => switch (value) {
    "Created" => .valueCreated,
    "Updated" => .valueUpdated,
    _ => throw ArgumentError('Unknown TriggersWhen value: $value'),
  };
}
