// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering WorkspaceCertificate resources.
class const WorkspaceCertificateState({
  /// Specifies the ID of the API Management Workspace. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? apiManagementWorkspaceId,

  /// Specifies the base64-encoded string containing the certificate in PKCS#12 (.pfx) format.
  ///
  /// &gt; **Note:** This is required when `password` is specified. Exactly one of `certificateDataBase64` or `keyVaultSecretId` must be specified.
  final pulumi.Input<String?>? certificateDataBase64,

  /// The expiration date of the API Management Workspace Certificate.
  final pulumi.Input<String?>? expiration,

  /// Specifies the ID of the key vault secret.
  ///
  /// &gt; **Note:** This is required when `userAssignedIdentityClientId` is specified. Exactly one of `certificateDataBase64` or `keyVaultSecretId` must be specified.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// Specifies the name of the API Management Workspace Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the password used to access the `certificateDataBase64`.
  final pulumi.Input<String?>? password,

  /// The subject name of the API Management Workspace Certificate.
  final pulumi.Input<String?>? subject,

  /// The thumbprint of the API Management Workspace Certificate.
  final pulumi.Input<String?>? thumbprint,

  /// Specifies the client ID of user-assigned identity to be used for accessing the `keyVaultSecretId`.
  final pulumi.Input<String?>? userAssignedIdentityClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': ?apiManagementWorkspaceId,
      'certificateDataBase64': ?certificateDataBase64,
      'expiration': ?expiration,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': ?name,
      'password': ?password,
      'subject': ?subject,
      'thumbprint': ?thumbprint,
      'userAssignedIdentityClientId': ?userAssignedIdentityClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeOptionalInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      certificateDataBase64: pulumi.decodeOptionalInput(
        map['certificateDataBase64'],
        pulumi.decodeString,
      ),
      expiration: pulumi.decodeOptionalInput(
        map['expiration'],
        pulumi.decodeString,
      ),
      keyVaultSecretId: pulumi.decodeOptionalInput(
        map['keyVaultSecretId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      subject: pulumi.decodeOptionalInput(map['subject'], pulumi.decodeString),
      thumbprint: pulumi.decodeOptionalInput(
        map['thumbprint'],
        pulumi.decodeString,
      ),
      userAssignedIdentityClientId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
