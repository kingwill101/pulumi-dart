// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_secret_versions_version.dart';

/// Result data returned by getSecretVersions.
class const GetSecretVersionsResult({
  /// (**Deprecated**) ARN of the secret. Use `secretArn` instead.
  final String? arn,
  final bool? includeDeprecated,

  /// (**Deprecated**) Name of the secret. Use `secretName` instead.
  final String? name,
  final String? region,

  /// ARN of the secret.
  final String? secretArn,
  final String? secretId,

  /// Name of the secret.
  final String? secretName,

  /// List of the versions of the secret. Attributes are specified below.
  final List<GetSecretVersionsVersion>? versions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'includeDeprecated': ?includeDeprecated,
      'name': ?name,
      'region': ?region,
      'secretArn': ?secretArn,
      'secretId': ?secretId,
      'secretName': ?secretName,
      'versions': ?switch (versions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetSecretVersionsVersion,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      includeDeprecated: pulumi.decodeOptional(
        map['includeDeprecated'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptional(map['secretArn'], pulumi.decodeString),
      secretId: pulumi.decodeOptional(map['secretId'], pulumi.decodeString),
      secretName: pulumi.decodeOptional(map['secretName'], pulumi.decodeString),
      versions: pulumi.decodeOptional(
        map['versions'],
        (value) =>
            pulumi.decodeObjectList(value, GetSecretVersionsVersion.fromMap),
      ),
    );
  }
}
