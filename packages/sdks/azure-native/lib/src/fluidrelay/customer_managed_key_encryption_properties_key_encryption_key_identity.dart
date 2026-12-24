// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cmk_identity_type.dart';

/// All identity configuration for Customer-managed key settings defining which identity should be used to auth to Key Vault.
class const CustomerManagedKeyEncryptionPropertiesKeyEncryptionKeyIdentity({
  /// Values can be SystemAssigned or UserAssigned
  final pulumi.Input<CmkIdentityType?>? identityType,

  /// user assigned identity to use for accessing key encryption key Url. Ex: /subscriptions/fa5fc227-a624-475e-b696-cdd604c735bc/resourceGroups/&lt;resource group&gt;/providers/Microsoft.ManagedIdentity/userAssignedIdentities/myId. Mutually exclusive with identityType systemAssignedIdentity.
  final pulumi.Input<String?>? userAssignedIdentityResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identityType':
          ?pulumi.Input.mapOptionalInputValue<CmkIdentityType, String>(
            identityType,
            (value) => value.wireValue,
          ),
      'userAssignedIdentityResourceId': ?userAssignedIdentityResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identityType: pulumi.decodeEnumOptionalInput(
        map['identityType'],
        CmkIdentityType.fromValue,
      ),
      userAssignedIdentityResourceId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
