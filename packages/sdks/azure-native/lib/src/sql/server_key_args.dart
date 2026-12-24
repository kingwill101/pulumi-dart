// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_server_key_args_doc}
/// The set of arguments for ServerKey.
/// {@endtemplate}
/// {@macro pulumi_sql_server_key_args_doc}
class const ServerKeyArgs({
  /// The name of the server key to be operated on (updated or created). The key name is required to be in the format of 'vault_key_version'. For example, if the keyId is https://YourVaultName.vault.azure.net/keys/YourKeyName/YourKeyVersion, then the server key name should be formatted as: YourVaultName_YourKeyName_YourKeyVersion
  final pulumi.Input<String?>? keyName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The server key type like 'ServiceManaged', 'AzureKeyVault'.
  required final pulumi.Input<dynamic> serverKeyType,

  /// The name of the server.
  required final pulumi.Input<String> serverName,

  /// The URI of the server key. If the ServerKeyType is AzureKeyVault, then the URI is required. The AKV URI is required to be in this format: 'https://YourVaultName.vault.azure.net/keys/YourKeyName/YourKeyVersion'
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyName': ?keyName,
      'resourceGroupName': resourceGroupName,
      'serverKeyType': serverKeyType,
      'serverName': serverName,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverKeyType: pulumi.decodeInput(map['serverKeyType'], (value) => value),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
