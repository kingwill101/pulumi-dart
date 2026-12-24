// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Describes a reference to Key Vault Secret
class const KeyVaultSecretReferenceResponse({
  /// The URL referencing a secret in a Key Vault.
  required final pulumi.Input<String> secretUrl,

  /// The relative URL of the Key Vault containing the secret.
  required final pulumi.Input<SubResourceResponse> sourceVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secretUrl': secretUrl,
      'sourceVault':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            sourceVault,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secretUrl: pulumi.decodeInput(map['secretUrl'], pulumi.decodeString),
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
