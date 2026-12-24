// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'database_acl_configuration.dart';
import 'database_encryption_configuration.dart';

/// {@template pulumi_athena_database_database_args_doc}
/// The set of arguments for Database.
/// {@endtemplate}
/// {@macro pulumi_athena_database_database_args_doc}
class const DatabaseArgs({
  /// That an Amazon S3 canned ACL should be set to control ownership of stored query results. See ACL Configuration below.
  final pulumi.Input<DatabaseAclConfiguration?>? aclConfiguration,

  /// Name of S3 bucket to save the results of the query execution.
  final pulumi.Input<String?>? bucket,

  /// Description of the database.
  final pulumi.Input<String?>? comment,

  /// Encryption key block AWS Athena uses to decrypt the data in S3, such as a KMS key. See Encryption Configuration below.
  final pulumi.Input<DatabaseEncryptionConfiguration?>? encryptionConfiguration,

  /// AWS account ID that you expect to be the owner of the Amazon S3 bucket.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Boolean that indicates all tables should be deleted from the database so that the database can be destroyed without error. The tables are *not* recoverable.
  final pulumi.Input<bool?>? forceDestroy,

  /// Name of the database to create.
  final pulumi.Input<String?>? name,

  /// Key-value map of custom metadata properties for the database definition.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the workgroup.
  final pulumi.Input<String?>? workgroup,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aclConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseAclConfiguration,
            Map<String, dynamic>
          >(aclConfiguration, (value) => value.toMap()),
      'bucket': ?bucket,
      'comment': ?comment,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            DatabaseEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'expectedBucketOwner': ?expectedBucketOwner,
      'forceDestroy': ?forceDestroy,
      'name': ?name,
      'properties': ?properties,
      'region': ?region,
      'workgroup': ?workgroup,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aclConfiguration: pulumi.decodeOptionalObjectInput(
        map['aclConfiguration'],
        DatabaseAclConfiguration.fromMap,
      ),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      comment: pulumi.decodeOptionalInput(map['comment'], pulumi.decodeString),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        DatabaseEncryptionConfiguration.fromMap,
      ),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      workgroup: pulumi.decodeOptionalInput(
        map['workgroup'],
        pulumi.decodeString,
      ),
    );
  }
}
