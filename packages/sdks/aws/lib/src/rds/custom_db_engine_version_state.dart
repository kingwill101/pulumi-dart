// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering CustomDbEngineVersion resources.
class const CustomDbEngineVersionState({
  /// ARN for the custom engine version.
  final pulumi.Input<String?>? arn,

  /// Date and time that the CEV was created.
  final pulumi.Input<String?>? createTime,

  /// Name of the Amazon S3 bucket that contains the database installation files.
  final pulumi.Input<String?>? databaseInstallationFilesS3BucketName,

  /// Prefix for the Amazon S3 bucket that contains the database installation files.
  final pulumi.Input<String?>? databaseInstallationFilesS3Prefix,

  /// Name of the DB parameter group family for the CEV.
  final pulumi.Input<String?>? dbParameterGroupFamily,

  /// Description of the CEV.
  final pulumi.Input<String?>? description,

  /// Name of the database engine. Valid values are `custom-oracle*`, `custom-sqlserver*`.
  final pulumi.Input<String?>? engine,

  /// Version of the database engine.
  final pulumi.Input<String?>? engineVersion,

  /// Name of the manifest file within the local filesystem. Conflicts with `manifest`.
  final pulumi.Input<String?>? filename,

  /// ID of the AMI that was created with the CEV.
  final pulumi.Input<String?>? imageId,

  /// ARN of the AWS KMS key that is used to encrypt the database installation files. Required for RDS Custom for Oracle.
  final pulumi.Input<String?>? kmsKeyId,

  /// Major version of the database engine.
  final pulumi.Input<String?>? majorEngineVersion,

  /// Manifest file, in JSON format, that contains the list of database installation files. Conflicts with `filename`.
  final pulumi.Input<String?>? manifest,

  /// Returned manifest file, in JSON format, service generated and often different from input `manifest`.
  final pulumi.Input<String?>? manifestComputed,

  /// Triggers updates. Must be set to a base64-encoded SHA256 hash of the manifest source specified with `filename`. The usual way to set this is filebase64sha256("manifest.json") where "manifest.json" is the local filename of the manifest source.
  final pulumi.Input<String?>? manifestHash,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the AMI to create the CEV from. Required for RDS Custom for SQL Server. For RDS Custom for Oracle, you can specify an AMI ID that was used in a different Oracle CEV.
  final pulumi.Input<String?>? sourceImageId,

  /// Status of the CEV. Valid values are `available`, `inactive`, `inactive-except-restore`.
  final pulumi.Input<String?>? status,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createTime': ?createTime,
      'databaseInstallationFilesS3BucketName':
          ?databaseInstallationFilesS3BucketName,
      'databaseInstallationFilesS3Prefix': ?databaseInstallationFilesS3Prefix,
      'dbParameterGroupFamily': ?dbParameterGroupFamily,
      'description': ?description,
      'engine': ?engine,
      'engineVersion': ?engineVersion,
      'filename': ?filename,
      'imageId': ?imageId,
      'kmsKeyId': ?kmsKeyId,
      'majorEngineVersion': ?majorEngineVersion,
      'manifest': ?manifest,
      'manifestComputed': ?manifestComputed,
      'manifestHash': ?manifestHash,
      'region': ?region,
      'sourceImageId': ?sourceImageId,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      databaseInstallationFilesS3BucketName: pulumi.decodeOptionalInput(
        map['databaseInstallationFilesS3BucketName'],
        pulumi.decodeString,
      ),
      databaseInstallationFilesS3Prefix: pulumi.decodeOptionalInput(
        map['databaseInstallationFilesS3Prefix'],
        pulumi.decodeString,
      ),
      dbParameterGroupFamily: pulumi.decodeOptionalInput(
        map['dbParameterGroupFamily'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      engine: pulumi.decodeOptionalInput(map['engine'], pulumi.decodeString),
      engineVersion: pulumi.decodeOptionalInput(
        map['engineVersion'],
        pulumi.decodeString,
      ),
      filename: pulumi.decodeOptionalInput(
        map['filename'],
        pulumi.decodeString,
      ),
      imageId: pulumi.decodeOptionalInput(map['imageId'], pulumi.decodeString),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      majorEngineVersion: pulumi.decodeOptionalInput(
        map['majorEngineVersion'],
        pulumi.decodeString,
      ),
      manifest: pulumi.decodeOptionalInput(
        map['manifest'],
        pulumi.decodeString,
      ),
      manifestComputed: pulumi.decodeOptionalInput(
        map['manifestComputed'],
        pulumi.decodeString,
      ),
      manifestHash: pulumi.decodeOptionalInput(
        map['manifestHash'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceImageId: pulumi.decodeOptionalInput(
        map['sourceImageId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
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
