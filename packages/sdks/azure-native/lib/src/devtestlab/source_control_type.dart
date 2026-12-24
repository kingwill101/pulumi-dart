import 'package:pulumi/pulumi.dart' as pulumi;

/// The artifact source's type.
enum SourceControlType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  vsoGit("VsoGit"),
  gitHub("GitHub"),
  storageAccount("StorageAccount");

  static SourceControlType fromValue(String value) => switch (value) {
    "VsoGit" => .vsoGit,
    "GitHub" => .gitHub,
    "StorageAccount" => .storageAccount,
    _ => throw ArgumentError('Unknown SourceControlType value: $value'),
  };
}
