// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Describes a reference to Key Vault Key
class const KeyVaultKeyReferenceResponse({
  /// The URL referencing a key encryption key in Key Vault.
  required final pulumi.Input<String> keyUrl,

  /// The relative URL of the Key Vault containing the key.
  required final pulumi.Input<SubResourceResponse> sourceVault,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyUrl': keyUrl,
      'sourceVault':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            sourceVault,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyUrl: pulumi.decodeInput(map['keyUrl'], pulumi.decodeString),
      sourceVault: pulumi.decodeObjectInput(
        map['sourceVault'],
        SubResourceResponse.fromMap,
      ),
    );
  }
}
