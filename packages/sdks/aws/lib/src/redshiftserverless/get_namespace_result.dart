// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getNamespace.
class const GetNamespaceResult({
  /// The username of the administrator for the first database created in the namespace.
  final String? adminUsername,

  /// ARN of the Redshift Serverless Namespace.
  final String? arn,

  /// The name of the first database created in the namespace.
  final String? dbName,

  /// ARN of the IAM role to set as a default in the namespace. When specifying `defaultIamRoleArn`, it also must be part of `iamRoles`.
  final String? defaultIamRoleArn,

  /// A list of IAM roles to associate with the namespace.
  final List<String>? iamRoles,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// ARN of the Amazon Web Services KMS key used to encrypt your data.
  final String? kmsKeyId,

  /// The types of logs the namespace can export. Available export types are `userlog`, `connectionlog`, and `useractivitylog`.
  final List<String>? logExports,

  /// The Redshift Namespace ID.
  final String? namespaceId,
  final String? namespaceName,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminUsername': ?adminUsername,
      'arn': ?arn,
      'dbName': ?dbName,
      'defaultIamRoleArn': ?defaultIamRoleArn,
      'iamRoles': ?iamRoles,
      'id': ?id,
      'kmsKeyId': ?kmsKeyId,
      'logExports': ?logExports,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminUsername: pulumi.decodeOptional(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      dbName: pulumi.decodeOptional(map['dbName'], pulumi.decodeString),
      defaultIamRoleArn: pulumi.decodeOptional(
        map['defaultIamRoleArn'],
        pulumi.decodeString,
      ),
      iamRoles: pulumi.decodeOptional(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptional(map['kmsKeyId'], pulumi.decodeString),
      logExports: pulumi.decodeOptional(
        map['logExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      namespaceId: pulumi.decodeOptional(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
