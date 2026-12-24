// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_sql_pool_transparent_data_encryption_args_doc}
/// The set of arguments for SqlPoolTransparentDataEncryption.
/// {@endtemplate}
/// {@macro pulumi_synapse_sql_pool_transparent_data_encryption_args_doc}
class const SqlPoolTransparentDataEncryptionArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SQL pool name
  required final pulumi.Input<String> sqlPoolName,

  /// The status of the database transparent data encryption.
  final pulumi.Input<dynamic>? status,

  /// The name of the transparent data encryption configuration.
  final pulumi.Input<String?>? transparentDataEncryptionName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'sqlPoolName': sqlPoolName,
      'status': ?status,
      'transparentDataEncryptionName': ?transparentDataEncryptionName,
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
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
      transparentDataEncryptionName: pulumi.decodeOptionalInput(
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
