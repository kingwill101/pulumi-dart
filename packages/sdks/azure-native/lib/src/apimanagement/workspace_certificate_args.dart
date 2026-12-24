// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_contract_create_properties.dart';

/// {@template pulumi_apimanagement_workspace_certificate_args_doc}
/// The set of arguments for WorkspaceCertificate.
/// {@endtemplate}
/// {@macro pulumi_apimanagement_workspace_certificate_args_doc}
class const WorkspaceCertificateArgs({
  /// Identifier of the certificate entity. Must be unique in the current API Management service instance.
  final pulumi.Input<String?>? certificateId,

  /// Base 64 encoded certificate using the application/x-pkcs12 representation.
  final pulumi.Input<String?>? data,

  /// KeyVault location details of the certificate.
  final pulumi.Input<KeyVaultContractCreateProperties?>? keyVault,

  /// Password for the Certificate
  final pulumi.Input<String?>? password,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the API Management service.
  required final pulumi.Input<String> serviceName,

  /// Workspace identifier. Must be unique in the current API Management service instance.
  required final pulumi.Input<String> workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'certificateId': ?certificateId,
      'data': ?data,
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultContractCreateProperties,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'password': ?password,
      'resourceGroupName': resourceGroupName,
      'serviceName': serviceName,
      'workspaceId': workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      certificateId: pulumi.decodeOptionalInput(
        map['certificateId'],
        pulumi.decodeString,
      ),
      data: pulumi.decodeOptionalInput(map['data'], pulumi.decodeString),
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        KeyVaultContractCreateProperties.fromMap,
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceName: pulumi.decodeInput(map['serviceName'], pulumi.decodeString),
      workspaceId: pulumi.decodeInput(map['workspaceId'], pulumi.decodeString),
    );
  }
}
