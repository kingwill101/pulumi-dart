import 'package:pulumi/pulumi.dart' as pulumi;

/// Update classifications included in the software update configuration.
enum LinuxUpdateClasses(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  unclassified("Unclassified"),
  critical("Critical"),
  security("Security"),
  other("Other");

  static LinuxUpdateClasses fromValue(String value) => switch (value) {
    "Unclassified" => .unclassified,
    "Critical" => .critical,
    "Security" => .security,
    "Other" => .other,
    _ => throw ArgumentError('Unknown LinuxUpdateClasses value: $value'),
  };
}
