// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_reference_response.dart';

/// Azure Key Vault secret reference.
class const AzureKeyVaultSecretReferenceResponse({
  /// The name of the secret in Azure Key Vault. Type: string (or Expression with resultType string).
  required final pulumi.Input<dynamic> secretName,

  /// The version of the secret in Azure Key Vault. The default value is the latest version of the secret. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? secretVersion,

  /// The Azure Key Vault linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> store,

  /// Type of the secret.
  /// Expected value is 'AzureKeyVaultSecret'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretName': secretName,
      'secretVersion': ?secretVersion,
      'store':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(store, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretName: pulumi.decodeInput(map['secretName'], (value) => value),
      secretVersion: pulumi.decodeOptionalInput(
        map['secretVersion'],
        (value) => value,
      ),
      store: pulumi.decodeObjectInput(
        map['store'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
