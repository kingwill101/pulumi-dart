// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_sql_encryption_protector_args_doc}
/// The set of arguments for EncryptionProtector.
/// {@endtemplate}
/// {@macro pulumi_sql_encryption_protector_args_doc}
class const EncryptionProtectorArgs({
  /// Key auto rotation opt-in flag. Either true or false.
  final pulumi.Input<bool?>? autoRotationEnabled,

  /// The name of the encryption protector to be updated.
  final pulumi.Input<String?>? encryptionProtectorName,

  /// The name of the resource group that contains the resource. You can obtain this value from the Azure Resource Manager API or the portal.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the server key.
  final pulumi.Input<String?>? serverKeyName,

  /// The encryption protector type like 'ServiceManaged', 'AzureKeyVault'.
  required final pulumi.Input<dynamic> serverKeyType,

  /// The name of the server.
  required final pulumi.Input<String> serverName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRotationEnabled': ?autoRotationEnabled,
      'encryptionProtectorName': ?encryptionProtectorName,
      'resourceGroupName': resourceGroupName,
      'serverKeyName': ?serverKeyName,
      'serverKeyType': serverKeyType,
      'serverName': serverName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRotationEnabled: pulumi.decodeOptionalInput(
        map['autoRotationEnabled'],
        pulumi.decodeBool,
      ),
      encryptionProtectorName: pulumi.decodeOptionalInput(
        map['encryptionProtectorName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serverKeyName: pulumi.decodeOptionalInput(
        map['serverKeyName'],
        pulumi.decodeString,
      ),
      serverKeyType: pulumi.decodeInput(map['serverKeyType'], (value) => value),
      serverName: pulumi.decodeInput(map['serverName'], pulumi.decodeString),
    );
  }
}
