import 'package:pulumi/pulumi.dart' as pulumi;

/// Determines who has admin permissions to the Azure DevOps pool.
enum AzureDevOpsPermissionType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  inherit("Inherit"),
  creatorOnly("CreatorOnly"),
  specificAccounts("SpecificAccounts");

  static AzureDevOpsPermissionType fromValue(String value) => switch (value) {
    "Inherit" => .inherit,
    "CreatorOnly" => .creatorOnly,
    "SpecificAccounts" => .specificAccounts,
    _ => throw ArgumentError('Unknown AzureDevOpsPermissionType value: $value'),
  };
}
