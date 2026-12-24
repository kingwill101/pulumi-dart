// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_secret.dart';

/// Result data returned by getSecret.
class const GetSecretResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,
  final List<GetSecretSecret>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'region': ?region,
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecretSecret, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, GetSecretSecret.fromMap),
      ),
    );
  }
}
