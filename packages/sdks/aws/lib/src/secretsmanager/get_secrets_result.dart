// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secrets_filter.dart';

/// Result data returned by getSecrets.
class const GetSecretsResult({
  /// Set of ARNs of the matched Secrets Manager secrets.
  final List<String>? arns,
  final List<GetSecretsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Set of names of the matched Secrets Manager secrets.
  final List<String>? names,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arns': ?arns,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSecretsFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'names': ?names,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSecretsFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
