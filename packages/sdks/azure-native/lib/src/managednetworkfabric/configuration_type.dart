import 'package:pulumi/pulumi.dart' as pulumi;

/// Input method to configure Network Tap Rule.
enum ConfigurationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueFile("File"),
  valueInline("Inline");

  static ConfigurationType fromValue(String value) => switch (value) {
    "File" => .valueFile,
    "Inline" => .valueInline,
    _ => throw ArgumentError('Unknown ConfigurationType value: $value'),
  };
}
