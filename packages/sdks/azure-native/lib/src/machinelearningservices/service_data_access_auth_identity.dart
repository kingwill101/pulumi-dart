import 'package:pulumi/pulumi.dart' as pulumi;

/// Indicates which identity to use to authenticate service data access to customer's storage.
enum ServiceDataAccessAuthIdentity(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  none("None"),
  workspaceSystemAssignedIdentity("WorkspaceSystemAssignedIdentity"),
  workspaceUserAssignedIdentity("WorkspaceUserAssignedIdentity");

  static ServiceDataAccessAuthIdentity fromValue(String value) =>
      switch (value) {
        "None" => .none,
        "WorkspaceSystemAssignedIdentity" => .workspaceSystemAssignedIdentity,
        "WorkspaceUserAssignedIdentity" => .workspaceUserAssignedIdentity,
        _ => throw ArgumentError(
          'Unknown ServiceDataAccessAuthIdentity value: $value',
        ),
      };
}
