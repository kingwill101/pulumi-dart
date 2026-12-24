// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_sql_pool_transparent_data_encryption_args_doc}
/// Arguments for getSqlPoolTransparentDataEncryption.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_sql_pool_transparent_data_encryption_args_doc}
class const GetSqlPoolTransparentDataEncryptionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SQL pool name
  required final pulumi.Input<String> sqlPoolName,

  /// The name of the transparent data encryption configuration.
  required final pulumi.Input<String> transparentDataEncryptionName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlPoolName': sqlPoolName,
      'transparentDataEncryptionName': transparentDataEncryptionName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      sqlPoolName: pulumi.decodeInput(map['sqlPoolName'], pulumi.decodeString),
      transparentDataEncryptionName: pulumi.decodeInput(
        map['transparentDataEncryptionName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
