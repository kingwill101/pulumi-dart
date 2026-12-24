// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_databricks_workspace_customer_managed_key_workspace_customer_managed_key_args_doc}
/// The set of arguments for WorkspaceCustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_databricks_workspace_customer_managed_key_workspace_customer_managed_key_args_doc}
class const WorkspaceCustomerManagedKeyArgs({
  required final pulumi.Input<String> keyVaultKeyId,

  /// The unique identifier of the databricks workspace in Databricks control plane.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVaultKeyId': keyVaultKeyId,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVaultKeyId: pulumi.decodeInput(
        map['keyVaultKeyId'],
        pulumi.decodeString,
      ),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
