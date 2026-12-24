// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// All identity configuration for Customer-managed key settings defining which identity should be used to auth to Key Vault.
class const ClusterPropertiesResponseKeyEncryptionKeyIdentity({
  /// Only userAssignedIdentity is supported in this API version; other types may be supported in the future
  final pulumi.Input<String?>? identityType,

  /// User assigned identity to use for accessing key encryption key Url. Ex: /subscriptions/&lt;sub uuid&gt;/resourceGroups/&lt;resource group&gt;/providers/Microsoft.ManagedIdentity/userAssignedIdentities/myId.
  final pulumi.Input<String?>? userAssignedIdentityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityType': ?identityType,
      'userAssignedIdentityResourceId': ?userAssignedIdentityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityType: pulumi.decodeOptionalInput(
        map['identityType'],
        pulumi.decodeString,
      ),
      userAssignedIdentityResourceId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
