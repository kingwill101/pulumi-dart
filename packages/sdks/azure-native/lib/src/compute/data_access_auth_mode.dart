import 'package:pulumi/pulumi.dart' as pulumi;

/// Additional authentication requirements when exporting or uploading to a disk or snapshot.
enum DataAccessAuthMode(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  azureActiveDirectory("AzureActiveDirectory"),
  none("None");

  static DataAccessAuthMode fromValue(String value) => switch (value) {
    "AzureActiveDirectory" => .azureActiveDirectory,
    "None" => .none,
    _ => throw ArgumentError('Unknown DataAccessAuthMode value: $value'),
  };
}
