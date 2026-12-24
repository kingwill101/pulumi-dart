import 'package:pulumi/pulumi.dart' as pulumi;

/// State of soft delete
enum SoftDeleteState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOff("Off"),
  valueOn("On"),
  valueAlwaysOn("AlwaysOn");

  static SoftDeleteState fromValue(String value) => switch (value) {
    "Off" => .valueOff,
    "On" => .valueOn,
    "AlwaysOn" => .valueAlwaysOn,
    _ => throw ArgumentError('Unknown SoftDeleteState value: $value'),
  };
}
