// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_key_response.dart';

/// Result data returned by listIntegrationAccountKeyVaultKeys.
class const ListIntegrationAccountKeyVaultKeysResult({
  /// The skip token.
  final String? skipToken,

  /// The key vault keys.
  final List<KeyVaultKeyResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'skipToken': ?skipToken,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<KeyVaultKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      skipToken: pulumi.decodeOptional(map['skipToken'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, KeyVaultKeyResponse.fromMap),
      ),
    );
  }
}
