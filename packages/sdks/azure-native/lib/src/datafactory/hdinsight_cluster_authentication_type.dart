import 'package:pulumi/pulumi.dart' as pulumi;

/// HDInsight cluster authentication type.
enum HDInsightClusterAuthenticationType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  basicAuth("BasicAuth"),
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity");

  static HDInsightClusterAuthenticationType fromValue(String value) =>
      switch (value) {
        "BasicAuth" => .basicAuth,
        "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
        "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
        _ => throw ArgumentError(
          'Unknown HDInsightClusterAuthenticationType value: $value',
        ),
      };
}
