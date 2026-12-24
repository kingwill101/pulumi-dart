// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Namespace resources.
class const NamespaceState({
  /// ARN of namespace's admin user credentials secret.
  final pulumi.Input<String?>? adminPasswordSecretArn,

  /// ID of the KMS key used to encrypt the namespace's admin credentials secret.
  final pulumi.Input<String?>? adminPasswordSecretKmsKeyId,

  /// The password of the administrator for the first database created in the namespace. Conflicts with `manageAdminPassword` and `adminUserPasswordWo`.
  final pulumi.Input<String?>? adminUserPassword,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The password of the administrator for the first database created in the namespace. Conflicts with `manageAdminPassword` and `adminUserPassword`. If set, requires `adminUserPasswordWoVersion` to be set.
  final pulumi.Input<String?>? adminUserPasswordWo,

  /// Required when `adminUserPasswordWo` is set. Changing this value triggers an update to `adminUserPasswordWo`.
  final pulumi.Input<int?>? adminUserPasswordWoVersion,

  /// The username of the administrator for the first database created in the namespace.
  final pulumi.Input<String?>? adminUsername,

  /// ARN of the Redshift Serverless Namespace.
  final pulumi.Input<String?>? arn,

  /// The name of the first database created in the namespace.
  final pulumi.Input<String?>? dbName,

  /// ARN of the IAM role to set as a default in the namespace. When specifying `defaultIamRoleArn`, it also must be part of `iamRoles`.
  final pulumi.Input<String?>? defaultIamRoleArn,

  /// A list of IAM roles to associate with the namespace.
  final pulumi.Input<List<String>?>? iamRoles,

  /// ARN of the Amazon Web Services KMS key used to encrypt your data.
  final pulumi.Input<String?>? kmsKeyId,

  /// The types of logs the namespace can export. Available export types are `userlog`, `connectionlog`, and `useractivitylog`.
  final pulumi.Input<List<String>?>? logExports,

  /// Whether to use AWS SecretManager to manage namespace's admin credentials. Conflicts with `adminUserPassword` and `adminUserPasswordWo`.
  final pulumi.Input<bool?>? manageAdminPassword,

  /// The Redshift Namespace ID.
  final pulumi.Input<String?>? namespaceId,

  /// The name of the namespace.
  final pulumi.Input<String?>? namespaceName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminPasswordSecretArn': ?adminPasswordSecretArn,
      'adminPasswordSecretKmsKeyId': ?adminPasswordSecretKmsKeyId,
      'adminUserPassword': ?adminUserPassword,
      'adminUserPasswordWo': ?adminUserPasswordWo,
      'adminUserPasswordWoVersion': ?adminUserPasswordWoVersion,
      'adminUsername': ?adminUsername,
      'arn': ?arn,
      'dbName': ?dbName,
      'defaultIamRoleArn': ?defaultIamRoleArn,
      'iamRoles': ?iamRoles,
      'kmsKeyId': ?kmsKeyId,
      'logExports': ?logExports,
      'manageAdminPassword': ?manageAdminPassword,
      'namespaceId': ?namespaceId,
      'namespaceName': ?namespaceName,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminPasswordSecretArn: pulumi.decodeOptionalInput(
        map['adminPasswordSecretArn'],
        pulumi.decodeString,
      ),
      adminPasswordSecretKmsKeyId: pulumi.decodeOptionalInput(
        map['adminPasswordSecretKmsKeyId'],
        pulumi.decodeString,
      ),
      adminUserPassword: pulumi.decodeOptionalInput(
        map['adminUserPassword'],
        pulumi.decodeString,
      ),
      adminUserPasswordWo: pulumi.decodeOptionalInput(
        map['adminUserPasswordWo'],
        pulumi.decodeString,
      ),
      adminUserPasswordWoVersion: pulumi.decodeOptionalInput(
        map['adminUserPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      adminUsername: pulumi.decodeOptionalInput(
        map['adminUsername'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      dbName: pulumi.decodeOptionalInput(map['dbName'], pulumi.decodeString),
      defaultIamRoleArn: pulumi.decodeOptionalInput(
        map['defaultIamRoleArn'],
        pulumi.decodeString,
      ),
      iamRoles: pulumi.decodeOptionalInput(
        map['iamRoles'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      logExports: pulumi.decodeOptionalInput(
        map['logExports'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      manageAdminPassword: pulumi.decodeOptionalInput(
        map['manageAdminPassword'],
        pulumi.decodeBool,
      ),
      namespaceId: pulumi.decodeOptionalInput(
        map['namespaceId'],
        pulumi.decodeString,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
