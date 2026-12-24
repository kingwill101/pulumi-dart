import 'package:pulumi/pulumi.dart' as pulumi;

/// Current mode of Maintenance Mode Configuration
enum Mode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueOn("On"),
  valueCanNotDelete("CanNotDelete"),
  valueOff("Off"),
  valueGeneral("General"),
  valueAdvanced("Advanced");

  static Mode fromValue(String value) => switch (value) {
    "On" => .valueOn,
    "CanNotDelete" => .valueCanNotDelete,
    "Off" => .valueOff,
    "General" => .valueGeneral,
    "Advanced" => .valueAdvanced,
    _ => throw ArgumentError('Unknown Mode value: $value'),
  };
}
