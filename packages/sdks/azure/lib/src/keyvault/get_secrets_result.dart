// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret.dart';

/// Result data returned by getSecrets.
class const GetSecretsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? keyVaultId,

  /// List containing names of secrets that exist in this Key Vault.
  final List<String>? names,

  /// One or more `secrets` blocks as defined below.
  final List<GetSecretsSecret>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'keyVaultId': ?keyVaultId,
      'names': ?names,
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecretsSecret, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      keyVaultId: pulumi.decodeOptional(map['keyVaultId'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, GetSecretsSecret.fromMap),
      ),
    );
  }
}
