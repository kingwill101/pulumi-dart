// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_netapp_account_encryption_account_encryption_args_doc}
/// The set of arguments for AccountEncryption.
/// {@endtemplate}
/// {@macro pulumi_netapp_account_encryption_account_encryption_args_doc}
class const AccountEncryptionArgs({
  /// The full resource ID of the cross-tenant key vault. This is recommended when using `federatedClientId` for cross-tenant scenarios to ensure proper validation by Azure APIs.
  final pulumi.Input<String?>? crossTenantKeyVaultResourceId,

  /// Specify the versionless ID of the encryption key.
  required final pulumi.Input<String> encryptionKey,

  /// The Client ID of the multi-tenant Entra ID application used to access cross-tenant key vaults. This is only required when accessing a key vault in a different tenant than the NetApp account.
  final pulumi.Input<String?>? federatedClientId,

  /// The ID of the NetApp account where volume under it will have customer managed keys-based encryption enabled.
  required final pulumi.Input<String> netappAccountId,

  /// The ID of the System Assigned Manged Identity. Conflicts with `userAssignedIdentityId`.
  final pulumi.Input<String?>? systemAssignedIdentityPrincipalId,

  /// The ID of the User Assigned Managed Identity. Conflicts with `systemAssignedIdentityPrincipalId`.
  final pulumi.Input<String?>? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossTenantKeyVaultResourceId': ?crossTenantKeyVaultResourceId,
      'encryptionKey': encryptionKey,
      'federatedClientId': ?federatedClientId,
      'netappAccountId': netappAccountId,
      'systemAssignedIdentityPrincipalId': ?systemAssignedIdentityPrincipalId,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossTenantKeyVaultResourceId: pulumi.decodeOptionalInput(
        map['crossTenantKeyVaultResourceId'],
        pulumi.decodeString,
      ),
      encryptionKey: pulumi.decodeInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      federatedClientId: pulumi.decodeOptionalInput(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      netappAccountId: pulumi.decodeInput(
        map['netappAccountId'],
        pulumi.decodeString,
      ),
      systemAssignedIdentityPrincipalId: pulumi.decodeOptionalInput(
        map['systemAssignedIdentityPrincipalId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
