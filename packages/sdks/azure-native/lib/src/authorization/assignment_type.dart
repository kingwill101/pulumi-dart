import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of policy assignment. Possible values are NotSpecified, System, SystemHidden, and Custom. Immutable.
enum AssignmentType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueSystem("System"),
  valueSystemHidden("SystemHidden"),
  valueCustom("Custom");

  static AssignmentType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "System" => .valueSystem,
    "SystemHidden" => .valueSystemHidden,
    "Custom" => .valueCustom,
    _ => throw ArgumentError('Unknown AssignmentType value: $value'),
  };
}
