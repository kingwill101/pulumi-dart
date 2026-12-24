import 'package:pulumi/pulumi.dart' as pulumi;

/// Property value
enum AmdSevSnpSpecification(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  disabled("disabled"),
  enabled("enabled");

  static AmdSevSnpSpecification fromValue(String value) => switch (value) {
    "disabled" => .disabled,
    "enabled" => .enabled,
    _ => throw ArgumentError('Unknown AmdSevSnpSpecification value: $value'),
  };
}
