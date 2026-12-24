// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_eventhub_namespace_customer_managed_key_namespace_customer_managed_key_args_doc}
/// The set of arguments for NamespaceCustomerManagedKey.
/// {@endtemplate}
/// {@macro pulumi_eventhub_namespace_customer_managed_key_namespace_customer_managed_key_args_doc}
class const NamespaceCustomerManagedKeyArgs({
  /// The ID of the EventHub Namespace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> eventhubNamespaceId,

  /// Whether to enable Infrastructure Encryption (Double Encryption). Changing this forces a new resource to be created.
  final pulumi.Input<bool?>? infrastructureEncryptionEnabled,

  /// The list of keys of Key Vault.
  required final pulumi.Input<List<String>> keyVaultKeyIds,

  /// The ID of a User Managed Identity that will be used to access Key Vaults that contain the encryption keys.
  ///
  /// &gt; **Note:** If using `userAssignedIdentityId`, ensure the User Assigned Identity is also assigned to the parent Event Hub.
  ///
  /// &gt; **Note:** If using `userAssignedIdentityId`, make sure to assign the identity the appropriate permissions to access the Key Vault key. Failure to grant `Get, UnwrapKey, and WrapKey` will cause this resource to fail to apply.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventhubNamespaceId': eventhubNamespaceId,
      'infrastructureEncryptionEnabled': ?infrastructureEncryptionEnabled,
      'keyVaultKeyIds': keyVaultKeyIds,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventhubNamespaceId: pulumi.decodeInput(
        map['eventhubNamespaceId'],
        pulumi.decodeString,
      ),
      infrastructureEncryptionEnabled: pulumi.decodeOptionalInput(
        map['infrastructureEncryptionEnabled'],
        pulumi.decodeBool,
      ),
      keyVaultKeyIds: pulumi.decodeInput(
        map['keyVaultKeyIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
