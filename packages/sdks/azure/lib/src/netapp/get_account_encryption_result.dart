// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAccountEncryption.
class const GetAccountEncryptionResult({
  final String? crossTenantKeyVaultResourceId,
  final String? encryptionKey,
  final String? federatedClientId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? netappAccountId,
  final String? systemAssignedIdentityPrincipalId,
  final String? userAssignedIdentityId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'crossTenantKeyVaultResourceId': ?crossTenantKeyVaultResourceId,
      'encryptionKey': ?encryptionKey,
      'federatedClientId': ?federatedClientId,
      'id': ?id,
      'netappAccountId': ?netappAccountId,
      'systemAssignedIdentityPrincipalId': ?systemAssignedIdentityPrincipalId,
      'userAssignedIdentityId': ?userAssignedIdentityId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      crossTenantKeyVaultResourceId: pulumi.decodeOptional(
        map['crossTenantKeyVaultResourceId'],
        pulumi.decodeString,
      ),
      encryptionKey: pulumi.decodeOptional(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      federatedClientId: pulumi.decodeOptional(
        map['federatedClientId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      netappAccountId: pulumi.decodeOptional(
        map['netappAccountId'],
        pulumi.decodeString,
      ),
      systemAssignedIdentityPrincipalId: pulumi.decodeOptional(
        map['systemAssignedIdentityPrincipalId'],
        pulumi.decodeString,
      ),
      userAssignedIdentityId: pulumi.decodeOptional(
        map['userAssignedIdentityId'],
        pulumi.decodeString,
      ),
    );
  }
}
