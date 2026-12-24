// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tenant_database_master_user_secret.dart';
import 'tenant_database_timeouts.dart';

/// Input properties used for looking up and filtering TenantDatabase resources.
class const TenantDatabaseState({
  /// ARN of the tenant database.
  final pulumi.Input<String?>? arn,

  /// Character set of the tenant database. Defaults to `AL32UTF8`.
  final pulumi.Input<String?>? characterSetName,

  /// Identifier of the DB instance that contains the tenant database.
  final pulumi.Input<String?>? dbInstanceIdentifier,

  /// Name of the DB snapshot created when the tenant database is deleted. Required unless `skipFinalSnapshot` is `true`.
  final pulumi.Input<String?>? finalSnapshotIdentifier,

  /// Whether to manage the master user password with AWS Secrets Manager. When `true`, conflicts with `masterUserPassword` and `masterUserPasswordWo`. Turning it off requires one of them.
  final pulumi.Input<bool?>? manageMasterUserPassword,

  /// Password for the master user. Stored in the Terraform state. Conflicts with `masterUserPasswordWo`.
  final pulumi.Input<String?>? masterUserPassword,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Password for the master user. Not stored in the Terraform state. Requires `masterUserPasswordWoVersion`.
  final pulumi.Input<String?>? masterUserPasswordWo,

  /// Version of `masterUserPasswordWo`. Change it to update the password.
  final pulumi.Input<int?>? masterUserPasswordWoVersion,

  /// ARN, ID, or alias of the AWS KMS key used to encrypt the Secrets Manager secret when `manageMasterUserPassword` is `true`. Can't be changed while `manageMasterUserPassword` is `true`; turn it off, apply, then turn it back on with the new key. After import, omit it or use the secret's key ARN. Defaults to the `aws/secretsmanager` key.
  final pulumi.Input<String?>? masterUserSecretKmsKeyId,

  /// Secrets Manager secret for the master user password when `manageMasterUserPassword` is `true`. See `masterUserSecret` Block below.
  final pulumi.Input<List<TenantDatabaseMasterUserSecret>?>? masterUserSecrets,

  /// Name of the master user for the tenant database.
  final pulumi.Input<String?>? masterUsername,

  /// National character set of the tenant database. Defaults to `AL16UTF16`.
  final pulumi.Input<String?>? ncharCharacterSetName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Whether to skip the final DB snapshot when the tenant database is deleted. Defaults to `false`.
  final pulumi.Input<bool?>? skipFinalSnapshot,

  /// Map of tags assigned to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  ///
  /// &gt; **Note:** One of `manageMasterUserPassword`, `masterUserPassword`, or `masterUserPasswordWo` is required by RDS when creating a tenant database.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Region-unique, immutable identifier of the tenant database.
  final pulumi.Input<String?>? tenantDatabaseResourceId,

  /// Name of the tenant database. Changing it renames the tenant database.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? tenantDbName,
  final pulumi.Input<TenantDatabaseTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'characterSetName': ?characterSetName,
      'dbInstanceIdentifier': ?dbInstanceIdentifier,
      'finalSnapshotIdentifier': ?finalSnapshotIdentifier,
      'manageMasterUserPassword': ?manageMasterUserPassword,
      'masterUserPassword': ?masterUserPassword,
      'masterUserPasswordWo': ?masterUserPasswordWo,
      'masterUserPasswordWoVersion': ?masterUserPasswordWoVersion,
      'masterUserSecretKmsKeyId': ?masterUserSecretKmsKeyId,
      'masterUserSecrets':
          ?pulumi.Input.mapOptionalInputValue<
            List<TenantDatabaseMasterUserSecret>,
            List<Map<String, dynamic>>
          >(
            masterUserSecrets,
            (value) =>
                pulumi.Input.encodeList<
                  TenantDatabaseMasterUserSecret,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'masterUsername': ?masterUsername,
      'ncharCharacterSetName': ?ncharCharacterSetName,
      'region': ?region,
      'skipFinalSnapshot': ?skipFinalSnapshot,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'tenantDatabaseResourceId': ?tenantDatabaseResourceId,
      'tenantDbName': ?tenantDbName,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            TenantDatabaseTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      characterSetName: pulumi.decodeOptionalInput(
        map['characterSetName'],
        pulumi.decodeString,
      ),
      dbInstanceIdentifier: pulumi.decodeOptionalInput(
        map['dbInstanceIdentifier'],
        pulumi.decodeString,
      ),
      finalSnapshotIdentifier: pulumi.decodeOptionalInput(
        map['finalSnapshotIdentifier'],
        pulumi.decodeString,
      ),
      manageMasterUserPassword: pulumi.decodeOptionalInput(
        map['manageMasterUserPassword'],
        pulumi.decodeBool,
      ),
      masterUserPassword: pulumi.decodeOptionalInput(
        map['masterUserPassword'],
        pulumi.decodeString,
      ),
      masterUserPasswordWo: pulumi.decodeOptionalInput(
        map['masterUserPasswordWo'],
        pulumi.decodeString,
      ),
      masterUserPasswordWoVersion: pulumi.decodeOptionalInput(
        map['masterUserPasswordWoVersion'],
        pulumi.decodeInt,
      ),
      masterUserSecretKmsKeyId: pulumi.decodeOptionalInput(
        map['masterUserSecretKmsKeyId'],
        pulumi.decodeString,
      ),
      masterUserSecrets: pulumi.decodeOptionalInput(
        map['masterUserSecrets'],
        (value) => pulumi.decodeObjectList(
          value,
          TenantDatabaseMasterUserSecret.fromMap,
        ),
      ),
      masterUsername: pulumi.decodeOptionalInput(
        map['masterUsername'],
        pulumi.decodeString,
      ),
      ncharCharacterSetName: pulumi.decodeOptionalInput(
        map['ncharCharacterSetName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      skipFinalSnapshot: pulumi.decodeOptionalInput(
        map['skipFinalSnapshot'],
        pulumi.decodeBool,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tenantDatabaseResourceId: pulumi.decodeOptionalInput(
        map['tenantDatabaseResourceId'],
        pulumi.decodeString,
      ),
      tenantDbName: pulumi.decodeOptionalInput(
        map['tenantDbName'],
        pulumi.decodeString,
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        TenantDatabaseTimeouts.fromMap,
      ),
    );
  }
}
