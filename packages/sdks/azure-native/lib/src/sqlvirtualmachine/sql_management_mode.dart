import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL Server Management type. NOTE: This parameter is not used anymore. API will automatically detect the Sql Management, refrain from using it.
enum SqlManagementMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  full("Full"),
  lightWeight("LightWeight"),
  noAgent("NoAgent");

  static SqlManagementMode fromValue(String value) => switch (value) {
    "Full" => .full,
    "LightWeight" => .lightWeight,
    "NoAgent" => .noAgent,
    _ => throw ArgumentError('Unknown SqlManagementMode value: $value'),
  };
}
