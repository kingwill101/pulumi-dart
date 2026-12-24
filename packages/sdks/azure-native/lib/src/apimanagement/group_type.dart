import 'package:pulumi/pulumi.dart' as pulumi;

/// Group type.
enum GroupType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCustom("custom"),
  valueSystem("system"),
  valueExternal("external");

  static GroupType fromValue(String value) => switch (value) {
    "custom" => .valueCustom,
    "system" => .valueSystem,
    "external" => .valueExternal,
    _ => throw ArgumentError('Unknown GroupType value: $value'),
  };
}
