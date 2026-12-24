// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_key_args_doc}
/// The set of arguments for Key.
/// {@endtemplate}
/// {@macro pulumi_synapse_key_args_doc}
class const KeyArgs({
  /// Used to activate the workspace after a customer managed key is provided.
  final pulumi.Input<bool?>? isActiveCMK,

  /// The name of the workspace key
  final pulumi.Input<String?>? keyName,

  /// The Key Vault Url of the workspace key.
  final pulumi.Input<String?>? keyVaultUrl,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the workspace.
  required final pulumi.Input<String> workspaceName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'isActiveCMK': ?isActiveCMK,
      'keyName': ?keyName,
      'keyVaultUrl': ?keyVaultUrl,
      'resourceGroupName': resourceGroupName,
      'workspaceName': workspaceName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      isActiveCMK: pulumi.decodeOptionalInput(
        map['isActiveCMK'],
        pulumi.decodeBool,
      ),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultUrl: pulumi.decodeOptionalInput(
        map['keyVaultUrl'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      workspaceName: pulumi.decodeInput(
        map['workspaceName'],
        pulumi.decodeString,
      ),
    );
  }
}
