// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'access_policy_entry.dart';

/// {@template pulumi_keyvault_access_policy_args_doc}
/// The set of arguments for AccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_keyvault_access_policy_args_doc}
class const AccessPolicyArgs({
  /// The definition of the access policy.
  required final pulumi.Input<AccessPolicyEntry> policy,

  /// Name of the resource group that contains the vault.
  required final pulumi.Input<String> resourceGroupName,

  /// Name of the Key Vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy':
          pulumi.Input.mapInputValue<AccessPolicyEntry, Map<String, dynamic>>(
            policy,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeObjectInput(
        map['policy'],
        AccessPolicyEntry.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
