import 'package:pulumi/pulumi.dart' as pulumi;

/// The type of policy definition. Possible values are NotSpecified, BuiltIn, Custom, and Static.
enum PolicyType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueNotSpecified("NotSpecified"),
  valueBuiltIn("BuiltIn"),
  valueCustom("Custom"),
  valueStatic("Static");

  static PolicyType fromValue(String value) => switch (value) {
    "NotSpecified" => .valueNotSpecified,
    "BuiltIn" => .valueBuiltIn,
    "Custom" => .valueCustom,
    "Static" => .valueStatic,
    _ => throw ArgumentError('Unknown PolicyType value: $value'),
  };
}
