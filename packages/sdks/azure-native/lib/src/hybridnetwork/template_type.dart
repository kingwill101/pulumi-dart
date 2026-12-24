import 'package:pulumi/pulumi.dart' as pulumi;

/// The template type.
enum TemplateType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueArmTemplate("ArmTemplate");

  static TemplateType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "ArmTemplate" => .valueArmTemplate,
    _ => throw ArgumentError('Unknown TemplateType value: $value'),
  };
}
