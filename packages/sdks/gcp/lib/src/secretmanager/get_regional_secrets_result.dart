// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_regional_secrets_secret.dart';

/// Result data returned by getRegionalSecrets.
class const GetRegionalSecretsResult({
  final String? filter,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The location in which the resource belongs.
  final String? location,

  /// The ID of the project in which the resource belongs.
  final String? project,

  /// A list of regional secrets present in the specified location and matching the filter. Structure is defined below.
  final List<GetRegionalSecretsSecret>? secrets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': ?filter,
      'id': ?id,
      'location': ?location,
      'project': ?project,
      'secrets': ?switch (secrets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRegionalSecretsSecret,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeOptional(map['filter'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      secrets: pulumi.decodeOptional(
        map['secrets'],
        (value) =>
            pulumi.decodeObjectList(value, GetRegionalSecretsSecret.fromMap),
      ),
    );
  }
}
