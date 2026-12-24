// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'package:pulumi_aws/s3.dart' as pulumi_aws_s3;

/// The set of arguments for constructing a Bucket resource.
class const Bucket({
  /// Sets the accelerate configuration of an existing bucket. Can be `Enabled` or `Suspended`. Cannot be used in `cn-north-1` or `us-gov-west-1`. This provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketAccelerateConfiguration` instead.
  final pulumi.Input<String?>? accelerationStatus,

  /// [Canned ACL](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl) to apply. Valid values are `private`, `public-read`, `public-read-write`, `aws-exec-read`, `authenticated-read`, and `log-delivery-write`. Defaults to `private`. Conflicts with `grant`. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketAcl` instead.
  final pulumi.Input<String?>? acl,

  /// Name of the bucket. If omitted, the provider will assign a random, unique name. Must be lowercase and less than or equal to 63 characters in length. A full list of bucket naming rules [may be found here](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html). The name must not be in the format `[bucketName]--[azid]--x-s3`. Use the `aws.s3.DirectoryBucket` resource to manage S3 Express buckets.
  final pulumi.Input<String?>? bucket,

  /// Namespace for the bucket. Determines bucket naming scope. Valid values: `account-regional`, `global`. Defaults to `global` (AWS).
  final pulumi.Input<String?>? bucketNamespace,

  /// Creates a unique bucket name beginning with the specified prefix. Conflicts with `bucket`. Must be lowercase and less than or equal to 37 characters in length. A full list of bucket naming rules [may be found here](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
  final pulumi.Input<String?>? bucketPrefix,

  /// Rule of [Cross-Origin Resource Sharing](https://docs.aws.amazon.com/AmazonS3/latest/dev/cors.html). See `corsRule` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketCorsConfiguration` instead.
  final pulumi.Input<List<pulumi_aws_s3.BucketCorsRule>?>? corsRules,

  /// Boolean that indicates all objects (including any [locked objects](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html)) should be deleted from the bucket *when the bucket is destroyed* so that the bucket can be destroyed without error. These objects are *not* recoverable. This only deletes objects when the bucket is destroyed, *not* when setting this parameter to `true`. Once this parameter is set to `true`, there must be a successful `pulumi up` run before a destroy is required to update this value in the resource state. Without a successful `pulumi up` after this parameter is set, this flag will have no effect. If setting this field in the same operation that would require replacing the bucket or destroying the bucket, this flag will not work. Additionally when importing a bucket, a successful `pulumi up` is required to set this value in state before it will take effect on a destroy operation.
  final pulumi.Input<bool?>? forceDestroy,

  /// [ACL policy grant](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#sample-acl). See `grant` Block below for details. Conflicts with `acl`. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketAcl` instead.
  final pulumi.Input<List<pulumi_aws_s3.BucketGrant>?>? grants,

  /// Configuration of [object lifecycle management](http://docs.aws.amazon.com/AmazonS3/latest/dev/object-lifecycle-mgmt.html). See `lifecycleRule` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketLifecycleConfiguration` instead.
  final pulumi.Input<List<pulumi_aws_s3.BucketLifecycleRule>?>? lifecycleRules,

  /// Configuration of [S3 bucket logging](https://docs.aws.amazon.com/AmazonS3/latest/UG/ManagingBucketLogging.html) parameters. See `logging` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketLogging` instead.
  final pulumi.Input<pulumi_aws_s3.BucketLogging?>? logging,

  /// Configuration of [S3 object locking](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock.html). See `objectLockConfiguration` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the `objectLockEnabled` parameter and the resource `aws.s3.BucketObjectLockConfiguration` instead.
  final pulumi.Input<pulumi_aws_s3.BucketObjectLockConfiguration?>?
  objectLockConfiguration,

  /// Whether this bucket has an Object Lock configuration enabled. Valid values are `true` or `false`. This argument is not supported in all regions or partitions.
  final pulumi.Input<bool?>? objectLockEnabled,

  /// Valid [bucket policy](https://docs.aws.amazon.com/AmazonS3/latest/dev/example-bucket-policies.html) JSON document. Note that if the policy document is not specific enough (but still valid), this provider may view the policy as constantly changing. In this case, please make sure you use the verbose/specific version of the policy. For more information about building AWS IAM policy documents with this provider, see the AWS IAM Policy Document Guide. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketPolicy` instead.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration of [replication configuration](http://docs.aws.amazon.com/AmazonS3/latest/dev/crr.html). See `replicationConfiguration` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketReplicationConfig` instead.
  final pulumi.Input<pulumi_aws_s3.BucketReplicationConfiguration?>?
  replicationConfiguration,

  /// Who should bear the cost of Amazon S3 data transfer. Can be either `BucketOwner` or `Requester`. By default, the owner of the S3 bucket would incur the costs of any data transfer. See [Requester Pays Buckets](http://docs.aws.amazon.com/AmazonS3/latest/dev/RequesterPaysBuckets.html) developer guide for more information. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketRequestPaymentConfiguration` instead.
  final pulumi.Input<String?>? requestPayer,

  /// Configuration of [server-side encryption configuration](http://docs.aws.amazon.com/AmazonS3/latest/dev/bucket-encryption.html). See `serverSideEncryptionConfiguration` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketServerSideEncryptionConfiguration` instead.
  final pulumi.Input<pulumi_aws_s3.BucketServerSideEncryptionConfiguration?>?
  serverSideEncryptionConfiguration,

  /// Map of tags to assign to the bucket. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Configuration of the [S3 bucket versioning state](https://docs.aws.amazon.com/AmazonS3/latest/dev/Versioning.html). See `versioning` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketVersioning` instead.
  final pulumi.Input<pulumi_aws_s3.BucketVersioning?>? versioning,

  /// Configuration of the [S3 bucket website](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html). See `website` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketWebsiteConfiguration` instead.
  final pulumi.Input<pulumi_aws_s3.BucketWebsite?>? website,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerationStatus': ?accelerationStatus,
      'acl': ?acl,
      'bucket': ?bucket,
      'bucketNamespace': ?bucketNamespace,
      'bucketPrefix': ?bucketPrefix,
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_s3.BucketCorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_s3.BucketCorsRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forceDestroy': ?forceDestroy,
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_s3.BucketGrant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_s3.BucketGrant,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lifecycleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_s3.BucketLifecycleRule>,
            List<Map<String, dynamic>>
          >(
            lifecycleRules,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_s3.BucketLifecycleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_s3.BucketLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'objectLockConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_s3.BucketObjectLockConfiguration,
            Map<String, dynamic>
          >(objectLockConfiguration, (value) => value.toMap()),
      'objectLockEnabled': ?objectLockEnabled,
      'policy': ?policy,
      'region': ?region,
      'replicationConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_s3.BucketReplicationConfiguration,
            Map<String, dynamic>
          >(replicationConfiguration, (value) => value.toMap()),
      'requestPayer': ?requestPayer,
      'serverSideEncryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_s3.BucketServerSideEncryptionConfiguration,
            Map<String, dynamic>
          >(serverSideEncryptionConfiguration, (value) => value.toMap()),
      'tags': ?tags,
      'versioning':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_s3.BucketVersioning,
            Map<String, dynamic>
          >(versioning, (value) => value.toMap()),
      'website':
          ?pulumi.Input.mapOptionalInputValue<
            pulumi_aws_s3.BucketWebsite,
            Map<String, dynamic>
          >(website, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerationStatus: pulumi.decodeOptionalInput(
        map['accelerationStatus'],
        pulumi.decodeString,
      ),
      acl: pulumi.decodeOptionalInput(map['acl'], pulumi.decodeString),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      bucketNamespace: pulumi.decodeOptionalInput(
        map['bucketNamespace'],
        pulumi.decodeString,
      ),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_s3.BucketCorsRule.fromMap,
        ),
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) =>
            pulumi.decodeObjectList(value, pulumi_aws_s3.BucketGrant.fromMap),
      ),
      lifecycleRules: pulumi.decodeOptionalInput(
        map['lifecycleRules'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_s3.BucketLifecycleRule.fromMap,
        ),
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        pulumi_aws_s3.BucketLogging.fromMap,
      ),
      objectLockConfiguration: pulumi.decodeOptionalObjectInput(
        map['objectLockConfiguration'],
        pulumi_aws_s3.BucketObjectLockConfiguration.fromMap,
      ),
      objectLockEnabled: pulumi.decodeOptionalInput(
        map['objectLockEnabled'],
        pulumi.decodeBool,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationConfiguration: pulumi.decodeOptionalObjectInput(
        map['replicationConfiguration'],
        pulumi_aws_s3.BucketReplicationConfiguration.fromMap,
      ),
      requestPayer: pulumi.decodeOptionalInput(
        map['requestPayer'],
        pulumi.decodeString,
      ),
      serverSideEncryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['serverSideEncryptionConfiguration'],
        pulumi_aws_s3.BucketServerSideEncryptionConfiguration.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versioning: pulumi.decodeOptionalObjectInput(
        map['versioning'],
        pulumi_aws_s3.BucketVersioning.fromMap,
      ),
      website: pulumi.decodeOptionalObjectInput(
        map['website'],
        pulumi_aws_s3.BucketWebsite.fromMap,
      ),
    );
  }
}
