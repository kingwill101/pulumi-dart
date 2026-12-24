// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_apimanagement_workspace_certificate_workspace_certificate_args_doc}
/// The set of arguments for WorkspaceCertificate.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_certificate_workspace_certificate_args_doc}
class const WorkspaceCertificateArgs({
  /// Specifies the ID of the API Management Workspace. Changing this forces a new resource to be created.
  required final pulumi.Input<String> apiManagementWorkspaceId,

  /// Specifies the base64-encoded string containing the certificate in PKCS#12 (.pfx) format.
  ///
  /// &gt; **Note:** This is required when `password` is specified. Exactly one of `certificateDataBase64` or `keyVaultSecretId` must be specified.
  final pulumi.Input<String?>? certificateDataBase64,

  /// Specifies the ID of the key vault secret.
  ///
  /// &gt; **Note:** This is required when `userAssignedIdentityClientId` is specified. Exactly one of `certificateDataBase64` or `keyVaultSecretId` must be specified.
  final pulumi.Input<String?>? keyVaultSecretId,

  /// Specifies the name of the API Management Workspace Certificate. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the password used to access the `certificateDataBase64`.
  final pulumi.Input<String?>? password,

  /// Specifies the client ID of user-assigned identity to be used for accessing the `keyVaultSecretId`.
  final pulumi.Input<String?>? userAssignedIdentityClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiManagementWorkspaceId': apiManagementWorkspaceId,
      'certificateDataBase64': ?certificateDataBase64,
      'keyVaultSecretId': ?keyVaultSecretId,
      'name': ?name,
      'password': ?password,
      'userAssignedIdentityClientId': ?userAssignedIdentityClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiManagementWorkspaceId: pulumi.decodeInput(
        map['apiManagementWorkspaceId'],
        pulumi.decodeString,
      ),
      certificateDataBase64: pulumi.decodeOptionalInput(
        map['certificateDataBase64'],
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
      userAssignedIdentityClientId: pulumi.decodeOptionalInput(
        map['userAssignedIdentityClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
