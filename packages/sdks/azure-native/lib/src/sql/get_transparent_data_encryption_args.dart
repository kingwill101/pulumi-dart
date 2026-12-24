// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_get_transparent_data_encryption_args_doc}
/// Arguments for getTransparentDataEncryption.
/// {@endtemplate}
/// {@macro pulumi_sql_get_transparent_data_encryption_args_doc}
class const GetTransparentDataEncryptionArgs({
  /// The name of the logical database for which the transparent data encryption is defined.
  required final pulumi.Input<String> databaseName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The name of the transparent data encryption configuration.
  required final pulumi.Input<String> tdeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'databaseName': databaseName,
      'resourceGroupName': resourceGroupName,
      'serverName': serverName,
      'tdeName': tdeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      databaseName: pulumi.decodeInput(
        map['databaseName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      tdeName: pulumi.decodeInput(map['tdeName'], pulumi.decodeString),
    );
  }
}
