// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_key_vault_secret_reference_response.dart';

/// Service principal credential.
class const ServicePrincipalCredentialResponse({
  /// List of tags that can be used for describing the Credential.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Credential description.
  final pulumi.Input<String?>? description,

  /// The app ID of the service principal used to authenticate
  final pulumi.Input<dynamic>? servicePrincipalId,

  /// The key of the service principal used to authenticate.
  final pulumi.Input<AzureKeyVaultSecretReferenceResponse?>?
  servicePrincipalKey,

  /// The ID of the tenant to which the service principal belongs
  final pulumi.Input<dynamic>? tenant,

  /// Type of credential.
  /// Expected value is 'ServicePrincipal'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'description': ?description,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey':
          ?pulumi.Input.mapOptionalInputValue<
            AzureKeyVaultSecretReferenceResponse,
            Map<String, dynamic>
          >(servicePrincipalKey, (value) => value.toMap()),
      'tenant': ?tenant,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        (value) => value,
      ),
      servicePrincipalKey: pulumi.decodeOptionalObjectInput(
        map['servicePrincipalKey'],
        AzureKeyVaultSecretReferenceResponse.fromMap,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
