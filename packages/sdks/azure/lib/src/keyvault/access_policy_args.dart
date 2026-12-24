// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_keyvault_access_policy_access_policy_args_doc}
/// The set of arguments for AccessPolicy.
/// {@endtemplate}
/// {@macro pulumi_keyvault_access_policy_access_policy_args_doc}
class const AccessPolicyArgs({
  /// The object ID of an Application in Azure Active Directory. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? applicationId,

  /// List of certificate permissions, must be one or more from the following: `Backup`, `Create`, `Delete`, `DeleteIssuers`, `Get`, `GetIssuers`, `Import`, `List`, `ListIssuers`, `ManageContacts`, `ManageIssuers`, `Purge`, `Recover`, `Restore`, `SetIssuers` and `Update`.
  final pulumi.Input<List<String>?>? certificatePermissions,

  /// List of key permissions, must be one or more from the following: `Backup`, `Create`, `Decrypt`, `Delete`, `Encrypt`, `Get`, `Import`, `List`, `Purge`, `Recover`, `Restore`, `Sign`, `UnwrapKey`, `Update`, `Verify`, `WrapKey`, `Release`, `Rotate`, `GetRotationPolicy` and `SetRotationPolicy`.
  final pulumi.Input<List<String>?>? keyPermissions,

  /// Specifies the id of the Key Vault resource. Changing this forces a new resource to be created.
  required final pulumi.Input<String> keyVaultId,

  /// The object ID of a user, service principal or security group in the Azure Active Directory tenant for the vault. The object ID of a service principal can be fetched from `azuread_service_principal.object_id`. The object ID must be unique for the list of access policies. Changing this forces a new resource to be created.
  required final pulumi.Input<String> objectId,

  /// List of secret permissions, must be one or more from the following: `Backup`, `Delete`, `Get`, `List`, `Purge`, `Recover`, `Restore` and `Set`.
  final pulumi.Input<List<String>?>? secretPermissions,

  /// List of storage permissions, must be one or more from the following: `Backup`, `Delete`, `DeleteSAS`, `Get`, `GetSAS`, `List`, `ListSAS`, `Purge`, `Recover`, `RegenerateKey`, `Restore`, `Set`, `SetSAS` and `Update`.
  final pulumi.Input<List<String>?>? storagePermissions,

  /// The Azure Active Directory tenant ID that should be used for authenticating requests to the key vault. Changing this forces a new resource to be created.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': ?applicationId,
      'certificatePermissions': ?certificatePermissions,
      'keyPermissions': ?keyPermissions,
      'keyVaultId': keyVaultId,
      'objectId': objectId,
      'secretPermissions': ?secretPermissions,
      'storagePermissions': ?storagePermissions,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      certificatePermissions: pulumi.decodeOptionalInput(
        map['certificatePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyPermissions: pulumi.decodeOptionalInput(
        map['keyPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyVaultId: pulumi.decodeInput(map['keyVaultId'], pulumi.decodeString),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      secretPermissions: pulumi.decodeOptionalInput(
        map['secretPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storagePermissions: pulumi.decodeOptionalInput(
        map['storagePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
