import 'package:pulumi/pulumi.dart' as pulumi;

/// Enable or Disable public network access to workspace
enum WorkspacePublicNetworkAccess(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueEnabled("Enabled"),
  valueDisabled("Disabled");

  static WorkspacePublicNetworkAccess fromValue(String value) =>
      switch (value) {
        "Enabled" => .valueEnabled,
        "Disabled" => .valueDisabled,
        _ => throw ArgumentError(
          'Unknown WorkspacePublicNetworkAccess value: $value',
        ),
      };
}
