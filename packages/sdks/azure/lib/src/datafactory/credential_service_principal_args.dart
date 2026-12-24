// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'credential_service_principal_service_principal_key.dart';

/// {@template pulumi_datafactory_credential_service_principal_credential_service_principal_args_doc}
/// The set of arguments for CredentialServicePrincipal.
/// {@endtemplate}
/// {@macro pulumi_datafactory_credential_service_principal_credential_service_principal_args_doc}
class const CredentialServicePrincipalArgs({
  /// List of tags that can be used for describing the Data Factory Credential.
  final pulumi.Input<List<String>?>? annotations,

  /// The Data Factory ID in which to associate the Credential with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Credential.
  final pulumi.Input<String?>? description,

  /// Specifies the name of the Credential. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The Client ID of the Service Principal.
  required final pulumi.Input<String> servicePrincipalId,

  /// A `servicePrincipalKey` block as defined below.
  final pulumi.Input<CredentialServicePrincipalServicePrincipalKey?>?
  servicePrincipalKey,

  /// The Tenant ID of the Service Principal.
  required final pulumi.Input<String> tenantId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'name': ?name,
      'servicePrincipalId': servicePrincipalId,
      'servicePrincipalKey':
          ?pulumi.Input.mapOptionalInputValue<
            CredentialServicePrincipalServicePrincipalKey,
            Map<String, dynamic>
          >(servicePrincipalKey, (value) => value.toMap()),
      'tenantId': tenantId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      servicePrincipalId: pulumi.decodeInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      servicePrincipalKey: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalKey'],
        CredentialServicePrincipalServicePrincipalKey.fromMap,
      ),
      tenantId: pulumi.decodeInput(map['tenantId'], pulumi.decodeString),
    );
  }
}
