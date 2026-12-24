// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'canary_artifact_config.dart';
import 'canary_run_config.dart';
import 'canary_schedule.dart';
import 'canary_vpc_config.dart';

/// {@template pulumi_synthetics_canary_canary_args_doc}
/// The set of arguments for Canary.
/// {@endtemplate}
/// {@macro pulumi_synthetics_canary_canary_args_doc}
class const CanaryArgs({
  /// configuration for canary artifacts, including the encryption-at-rest settings for artifacts that the canary uploads to Amazon S3. See Artifact Config.
  final pulumi.Input<CanaryArtifactConfig?>? artifactConfig,

  /// Location in Amazon S3 where Synthetics stores artifacts from the test runs of this canary.
  required final pulumi.Input<String> artifactS3Location,

  /// Specifies whether to also delete the Lambda functions and layers used by this canary. The default is `false`.
  final pulumi.Input<bool?>? deleteLambda,

  /// ARN of the IAM role to be used to run the canary. see [AWS Docs](https://docs.aws.amazon.com/AmazonSynthetics/latest/APIReference/API_CreateCanary.html#API_CreateCanary_RequestSyntax) for permissions needs for IAM Role.
  required final pulumi.Input<String> executionRoleArn,

  /// Number of days to retain data about failed runs of this canary. If you omit this field, the default of 31 days is used. The valid range is 1 to 455 days.
  final pulumi.Input<int?>? failureRetentionPeriod,

  /// Entry point to use for the source code when running the canary. This value must end with the string `.handler` .
  required final pulumi.Input<String> handler,

  /// ARN of the customer-managed KMS key used to encrypt the environment variables of the canary's Lambda function at rest. If omitted, an AWS owned key is used. Note that this is distinct from `artifact_config.s3_encryption.kms_key_arn`, which encrypts the artifacts the canary uploads to Amazon S3.
  final pulumi.Input<String?>? kmsKeyArn,

  /// Name for this canary. Has a maximum length of 255 characters. Valid characters are lowercase alphanumeric, hyphen, or underscore.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration block for individual canary runs. Detailed below.
  final pulumi.Input<CanaryRunConfig?>? runConfig,

  /// Runtime version to use for the canary. Versions change often so consult the [Amazon CloudWatch documentation](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/CloudWatch_Synthetics_Canaries_Library.html) for the latest valid versions. Values include `syn-python-selenium-1.0`, `syn-nodejs-puppeteer-3.0`, `syn-nodejs-2.2`, `syn-nodejs-2.1`, `syn-nodejs-2.0`, and `syn-1.0`.
  required final pulumi.Input<String> runtimeVersion,

  /// Full bucket name which is used if your canary script is located in S3. The bucket must already exist. **Conflicts with `zipFile`.**
  final pulumi.Input<String?>? s3Bucket,

  /// S3 key of your script. **Conflicts with `zipFile`.**
  final pulumi.Input<String?>? s3Key,

  /// S3 version ID of your script. **Conflicts with `zipFile`.**
  final pulumi.Input<String?>? s3Version,

  /// Configuration block providing how often the canary is to run and when these test runs are to stop. Detailed below.
  ///
  /// The following arguments are optional:
  required final pulumi.Input<CanarySchedule> schedule,

  /// Whether to run or stop the canary.
  final pulumi.Input<bool?>? startCanary,

  /// Number of days to retain data about successful runs of this canary. If you omit this field, the default of 31 days is used. The valid range is 1 to 455 days.
  final pulumi.Input<int?>? successRetentionPeriod,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration block. Detailed below.
  final pulumi.Input<CanaryVpcConfig?>? vpcConfig,

  /// ZIP file that contains the script, if you input your canary script directly into the canary instead of referring to an S3 location. It can be up to 225KB. **Conflicts with `s3Bucket`, `s3Key`, and `s3Version`.**
  final pulumi.Input<String?>? zipFile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'artifactConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryArtifactConfig,
            Map<String, dynamic>
          >(artifactConfig, (value) => value.toMap()),
      'artifactS3Location': artifactS3Location,
      'deleteLambda': ?deleteLambda,
      'executionRoleArn': executionRoleArn,
      'failureRetentionPeriod': ?failureRetentionPeriod,
      'handler': handler,
      'kmsKeyArn': ?kmsKeyArn,
      'name': ?name,
      'region': ?region,
      'runConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryRunConfig,
            Map<String, dynamic>
          >(runConfig, (value) => value.toMap()),
      'runtimeVersion': runtimeVersion,
      's3Bucket': ?s3Bucket,
      's3Key': ?s3Key,
      's3Version': ?s3Version,
      'schedule':
          pulumi.Input.mapInputValue<CanarySchedule, Map<String, dynamic>>(
            schedule,
            (value) => value.toMap(),
          ),
      'startCanary': ?startCanary,
      'successRetentionPeriod': ?successRetentionPeriod,
      'tags': ?tags,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            CanaryVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
      'zipFile': ?zipFile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      artifactConfig: pulumi.decodeOptionalObjectInput(
        map['artifactConfig'],
        CanaryArtifactConfig.fromMap,
      ),
      artifactS3Location: pulumi.decodeInput(
        map['artifactS3Location'],
        pulumi.decodeString,
      ),
      deleteLambda: pulumi.decodeOptionalInput(
        map['deleteLambda'],
        pulumi.decodeBool,
      ),
      executionRoleArn: pulumi.decodeInput(
        map['executionRoleArn'],
        pulumi.decodeString,
      ),
      failureRetentionPeriod: pulumi.decodeOptionalInput(
        map['failureRetentionPeriod'],
        pulumi.decodeInt,
      ),
      handler: pulumi.decodeInput(map['handler'], pulumi.decodeString),
      kmsKeyArn: pulumi.decodeOptionalInput(
        map['kmsKeyArn'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      runConfig: pulumi.decodeOptionalObjectInput(
        map['runConfig'],
        CanaryRunConfig.fromMap,
      ),
      runtimeVersion: pulumi.decodeInput(
        map['runtimeVersion'],
        pulumi.decodeString,
      ),
      s3Bucket: pulumi.decodeOptionalInput(
        map['s3Bucket'],
        pulumi.decodeString,
      ),
      s3Key: pulumi.decodeOptionalInput(map['s3Key'], pulumi.decodeString),
      s3Version: pulumi.decodeOptionalInput(
        map['s3Version'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeObjectInput(
        map['schedule'],
        CanarySchedule.fromMap,
      ),
      startCanary: pulumi.decodeOptionalInput(
        map['startCanary'],
        pulumi.decodeBool,
      ),
      successRetentionPeriod: pulumi.decodeOptionalInput(
        map['successRetentionPeriod'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        CanaryVpcConfig.fromMap,
      ),
      zipFile: pulumi.decodeOptionalInput(map['zipFile'], pulumi.decodeString),
    );
  }
}
