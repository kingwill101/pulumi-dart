import 'package:pulumi/pulumi.dart' as pulumi;

/// the entity query kind
enum CustomEntityQueryKind(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueActivity("Activity");

  static CustomEntityQueryKind fromValue(String value) => switch (value) {
    "Activity" => .valueActivity,
    _ => throw ArgumentError('Unknown CustomEntityQueryKind value: $value'),
  };
}
