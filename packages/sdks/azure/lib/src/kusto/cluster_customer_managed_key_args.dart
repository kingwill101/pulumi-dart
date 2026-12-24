// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kusto_cluster_customer_managed_key_cluster_customer_managed_key_args_doc}
/// The set of arguments for ClusterCustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_kusto_cluster_customer_managed_key_cluster_customer_managed_key_args_doc}
class const ClusterCustomerManagedKeyArgs({
  /// The ID of the Kusto Cluster. Changing this forces a new resource to be created.
  required final pulumi.Input<String> clusterId,

  /// The name of Key Vault Key.
  final pulumi.Input<String?>? keyName,

  /// The ID of the Key Vault for CMK encryption.
  final pulumi.Input<String?>? keyVaultId,

  /// The version of Key Vault Key.
  final pulumi.Input<String?>? keyVersion,

  /// The Managed HSM Key ID for CMK encryption.
  ///
  /// &gt; **Note:** Exactly one of `managedHsmKeyId` or `keyVaultId` must be specified.
  final pulumi.Input<String?>? managedHsmKeyId,

  /// The user assigned identity that has access to the Key Vault Key. If not specified, system assigned identity will be used.
  final pulumi.Input<String?>? userIdentity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'keyName': ?keyName,
      'keyVaultId': ?keyVaultId,
      'keyVersion': ?keyVersion,
      'managedHsmKeyId': ?managedHsmKeyId,
      'userIdentity': ?userIdentity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      keyName: pulumi.decodeOptionalInput(map['keyName'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptionalInput(
        map['keyVaultId'],
        pulumi.decodeString,
      ),
      keyVersion: pulumi.decodeOptionalInput(
        map['keyVersion'],
        pulumi.decodeString,
      ),
      managedHsmKeyId: pulumi.decodeOptionalInput(
        map['managedHsmKeyId'],
        pulumi.decodeString,
      ),
      userIdentity: pulumi.decodeOptionalInput(
        map['userIdentity'],
        pulumi.decodeString,
      ),
    );
  }
}
