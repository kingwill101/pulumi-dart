// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_encryption_protector_args_doc}
/// Arguments for getEncryptionProtector.
/// {@endtemplate}
/// {@macro pulumi_sql_get_encryption_protector_args_doc}
class const GetEncryptionProtectorArgs({
  /// The name of the encryption protector to be retrieved.
  required final pulumi.Input<String> encryptionProtectorName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'encryptionProtectorName': encryptionProtectorName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      encryptionProtectorName: pulumi.decodeInput(
        map['encryptionProtectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
