// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_secretsynccontroller_get_secret_sync_args_doc}
/// Arguments for getSecretSync.
/// {@endtemplate}
/// {@macro pulumi_secretsynccontroller_get_secret_sync_args_doc}
class const GetSecretSyncArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the SecretSync
  required final pulumi.Input<String> secretSyncName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'secretSyncName': secretSyncName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secretSyncName: pulumi.decodeInput(
        map['secretSyncName'],
        pulumi.decodeString,
      ),
    );
  }
}
