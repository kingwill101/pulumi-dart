// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'health_bot_key_response.dart';

/// Result data returned by listBotSecrets.
class const ListBotSecretsResult({
  /// Array of Azure Health Bot Secrets.
  final List<HealthBotKeyResponse>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<HealthBotKeyResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, HealthBotKeyResponse.fromMap),
      ),
    );
  }
}
