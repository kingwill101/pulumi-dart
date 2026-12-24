// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_secret.dart';

/// Result data returned by getSecrets.
class const GetSecretsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The ID of the project in which the resource belongs.
  final String? project,

  /// A list of secrets matching the filter. Structure is defined below.
  final List<GetSecretsSecret>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'project': ?project,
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
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) => pulumi.decodeObjectList(value, GetSecretsSecret.fromMap),
      ),
    );
  }
}
