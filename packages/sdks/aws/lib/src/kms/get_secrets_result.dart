// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret.dart';

/// Result data returned by getSecrets.
class const GetSecretsResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Map containing each `secret` `name` as the key with its decrypted plaintext value
  final Map<String, String>? plaintext,
  final String? region,
  final List<GetSecretsSecret>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'plaintext': ?plaintext,
      'region': ?region,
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
      plaintext: pulumi.decodeOptional(
        map['plaintext'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, GetSecretsSecret.fromMap),
      ),
    );
  }
}
