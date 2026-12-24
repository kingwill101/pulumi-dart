import 'package:pulumi/pulumi.dart' as pulumi;

/// Type of the registry adapter.
enum RegistryAdapterType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  binary("Binary"),
  string_("String"),
  expandString("Expand_String"),
  multiString("Multi_String"),
  dWord("DWord"),
  qWord("QWord");

  static RegistryAdapterType fromValue(String value) => switch (value) {
    "Binary" => .binary,
    "String" => .string_,
    "Expand_String" => .expandString,
    "Multi_String" => .multiString,
    "DWord" => .dWord,
    "QWord" => .qWord,
    _ => throw ArgumentError('Unknown RegistryAdapterType value: $value'),
  };
}
