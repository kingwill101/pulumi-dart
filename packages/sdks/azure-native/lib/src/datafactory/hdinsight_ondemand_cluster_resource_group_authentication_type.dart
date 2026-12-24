import 'package:pulumi/pulumi.dart' as pulumi;

/// HDInsight On-demand cluster resource group authentication type.
enum HDInsightOndemandClusterResourceGroupAuthenticationType(
  @override final String wireValue,
) implements pulumi.PulumiEnum<String> {
  servicePrincipalKey("ServicePrincipalKey"),
  systemAssignedManagedIdentity("SystemAssignedManagedIdentity"),
  userAssignedManagedIdentity("UserAssignedManagedIdentity");

  static HDInsightOndemandClusterResourceGroupAuthenticationType fromValue(
    String value,
  ) => switch (value) {
    "ServicePrincipalKey" => .servicePrincipalKey,
    "SystemAssignedManagedIdentity" => .systemAssignedManagedIdentity,
    "UserAssignedManagedIdentity" => .userAssignedManagedIdentity,
    _ => throw ArgumentError(
      'Unknown HDInsightOndemandClusterResourceGroupAuthenticationType value: $value',
    ),
  };
}
