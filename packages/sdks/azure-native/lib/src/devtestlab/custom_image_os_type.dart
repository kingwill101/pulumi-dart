import 'package:pulumi/pulumi.dart' as pulumi;

/// The OS type of the custom image (i.e. Windows, Linux)
enum CustomImageOsType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  windows("Windows"),
  linux("Linux"),
  none("None");

  static CustomImageOsType fromValue(String value) => switch (value) {
    "Windows" => .windows,
    "Linux" => .linux,
    "None" => .none,
    _ => throw ArgumentError('Unknown CustomImageOsType value: $value'),
  };
}
