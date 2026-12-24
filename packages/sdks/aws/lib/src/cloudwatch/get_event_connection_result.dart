// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventConnection.
class const GetEventConnectionResult({
  /// ARN of the connection.
  final String? arn,

  /// Type of authorization specified for the connection. One of `API_KEY`,`BASIC`,`OAUTH_CLIENT_CREDENTIALS`.
  final String? authorizationType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Optional) Identifier of the AWS KMS customer managed key for EventBridge to use to encrypt the connection, if one has been specified.
  final String? kmsKeyIdentifier,
  final String? name,
  final String? region,

  /// ARN of the secret created from the authorization parameters specified for the connection.
  final String? secretArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'authorizationType': ?authorizationType,
      'id': ?id,
      'kmsKeyIdentifier': ?kmsKeyIdentifier,
      'name': ?name,
      'region': ?region,
      'secretArn': ?secretArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      authorizationType: pulumi.decodeOptional(
        map['authorizationType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyIdentifier: pulumi.decodeOptional(
        map['kmsKeyIdentifier'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptional(map['secretArn'], pulumi.decodeString),
    );
  }
}
