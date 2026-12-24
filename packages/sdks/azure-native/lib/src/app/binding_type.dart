import 'package:pulumi/pulumi.dart' as pulumi;

/// Custom Domain binding type.
enum BindingType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueDisabled("Disabled"),
  valueSniEnabled("SniEnabled"),
  valueAuto("Auto");

  static BindingType fromValue(String value) => switch (value) {
    "Disabled" => .valueDisabled,
    "SniEnabled" => .valueSniEnabled,
    "Auto" => .valueAuto,
    _ => throw ArgumentError('Unknown BindingType value: $value'),
  };
}
