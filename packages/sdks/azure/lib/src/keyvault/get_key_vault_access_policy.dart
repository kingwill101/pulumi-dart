// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetKeyVaultAccessPolicy({
  /// The Object ID of a Azure Active Directory Application.
  required final pulumi.Input<String> applicationId,

  /// A list of certificate permissions applicable to this Access Policy.
  required final pulumi.Input<List<String>> certificatePermissions,

  /// A list of key permissions applicable to this Access Policy.
  required final pulumi.Input<List<String>> keyPermissions,

  /// An Object ID of a User, Service Principal or Security Group.
  required final pulumi.Input<String> objectId,

  /// A list of secret permissions applicable to this Access Policy.
  required final pulumi.Input<List<String>> secretPermissions,

  /// A list of storage permissions applicable to this Access Policy.
  required final pulumi.Input<List<String>> storagePermissions,

  /// The Azure Active Directory Tenant ID used to authenticate requests for this Key Vault.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationId': applicationId,
      'certificatePermissions': certificatePermissions,
      'keyPermissions': keyPermissions,
      'objectId': objectId,
      'secretPermissions': secretPermissions,
      'storagePermissions': storagePermissions,
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      certificatePermissions: pulumi.decodeInput(
        map['certificatePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      keyPermissions: pulumi.decodeInput(
        map['keyPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      objectId: pulumi.decodeInput(map['objectId'], pulumi.decodeString),
      secretPermissions: pulumi.decodeInput(
        map['secretPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storagePermissions: pulumi.decodeInput(
        map['storagePermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
