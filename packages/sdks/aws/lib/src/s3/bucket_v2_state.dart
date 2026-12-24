// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_v2_cors_rule.dart';
import 'bucket_v2_grant.dart';
import 'bucket_v2_lifecycle_rule.dart';
import 'bucket_v2_logging.dart';
import 'bucket_v2_object_lock_configuration.dart';
import 'bucket_v2_replication_configuration.dart';
import 'bucket_v2_server_side_encryption_configuration.dart';
import 'bucket_v2_versioning.dart';
import 'bucket_v2_website.dart';

/// Input properties used for looking up and filtering BucketV2 resources.
class const BucketV2State({
  /// Sets the accelerate configuration of an existing bucket. Can be `Enabled` or `Suspended`. Cannot be used in `cn-north-1` or `us-gov-west-1`. This provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketAccelerateConfiguration` instead.
  final pulumi.Input<String?>? accelerationStatus,

  /// [Canned ACL](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl) to apply. Valid values are `private`, `public-read`, `public-read-write`, `aws-exec-read`, `authenticated-read`, and `log-delivery-write`. Defaults to `private`. Conflicts with `grant`. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketAcl` instead.
  final pulumi.Input<String?>? acl,

  /// ARN of the bucket. Will be of format `arn:aws:s3:::bucketname`.
  final pulumi.Input<String?>? arn,

  /// Name of the bucket. If omitted, the provider will assign a random, unique name. Must be lowercase and less than or equal to 63 characters in length. A full list of bucket naming rules [may be found here](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html). The name must not be in the format `[bucketName]--[azid]--x-s3`. Use the `aws.s3.DirectoryBucket` resource to manage S3 Express buckets.
  final pulumi.Input<String?>? bucket,

  /// Bucket domain name. Will be of format `bucketname.s3.amazonaws.com`.
  final pulumi.Input<String?>? bucketDomainName,

  /// Namespace for the bucket. Determines bucket naming scope. Valid values: `account-regional`, `global`. Defaults to `global` (AWS).
  final pulumi.Input<String?>? bucketNamespace,

  /// Creates a unique bucket name beginning with the specified prefix. Conflicts with `bucket`. Must be lowercase and less than or equal to 37 characters in length. A full list of bucket naming rules [may be found here](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html).
  final pulumi.Input<String?>? bucketPrefix,

  /// AWS region this bucket resides in.
  final pulumi.Input<String?>? bucketRegion,

  /// Bucket region-specific domain name. The bucket domain name including the region name. Please refer to the [S3 endpoints reference](https://docs.aws.amazon.com/general/latest/gr/s3.html#s3_region) for format. Note: AWS CloudFront allows specifying an S3 region-specific endpoint when creating an S3 origin. This will prevent redirect issues from CloudFront to the S3 Origin URL. For more information, see the [Virtual Hosted-Style Requests for Other Regions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/VirtualHosting.html#deprecated-global-endpoint) section in the AWS S3 User Guide.
  final pulumi.Input<String?>? bucketRegionalDomainName,

  /// Rule of [Cross-Origin Resource Sharing](https://docs.aws.amazon.com/AmazonS3/latest/dev/cors.html). See `corsRule` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketCorsConfiguration` instead.
  final pulumi.Input<List<BucketV2CorsRule>?>? corsRules,

  /// Boolean that indicates all objects (including any [locked objects](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock-overview.html)) should be deleted from the bucket *when the bucket is destroyed* so that the bucket can be destroyed without error. These objects are *not* recoverable. This only deletes objects when the bucket is destroyed, *not* when setting this parameter to `true`. Once this parameter is set to `true`, there must be a successful `pulumi up` run before a destroy is required to update this value in the resource state. Without a successful `pulumi up` after this parameter is set, this flag will have no effect. If setting this field in the same operation that would require replacing the bucket or destroying the bucket, this flag will not work. Additionally when importing a bucket, a successful `pulumi up` is required to set this value in state before it will take effect on a destroy operation.
  final pulumi.Input<bool?>? forceDestroy,

  /// [ACL policy grant](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#sample-acl). See `grant` Block below for details. Conflicts with `acl`. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketAcl` instead.
  final pulumi.Input<List<BucketV2Grant>?>? grants,

  /// [Route 53 Hosted Zone ID](https://docs.aws.amazon.com/general/latest/gr/rande.html#s3_website_region_endpoints) for this bucket's region.
  final pulumi.Input<String?>? hostedZoneId,

  /// Configuration of [object lifecycle management](http://docs.aws.amazon.com/AmazonS3/latest/dev/object-lifecycle-mgmt.html). See `lifecycleRule` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketLifecycleConfiguration` instead.
  final pulumi.Input<List<BucketV2LifecycleRule>?>? lifecycleRules,

  /// Configuration of [S3 bucket logging](https://docs.aws.amazon.com/AmazonS3/latest/UG/ManagingBucketLogging.html) parameters. See `logging` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketLogging` instead.
  final pulumi.Input<List<BucketV2Logging>?>? loggings,

  /// Configuration of [S3 object locking](https://docs.aws.amazon.com/AmazonS3/latest/dev/object-lock.html). See `objectLockConfiguration` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the `objectLockEnabled` parameter and the resource `aws.s3.BucketObjectLockConfiguration` instead.
  final pulumi.Input<BucketV2ObjectLockConfiguration?>? objectLockConfiguration,

  /// Whether this bucket has an Object Lock configuration enabled. Valid values are `true` or `false`. This argument is not supported in all regions or partitions.
  final pulumi.Input<bool?>? objectLockEnabled,

  /// Valid [bucket policy](https://docs.aws.amazon.com/AmazonS3/latest/dev/example-bucket-policies.html) JSON document. Note that if the policy document is not specific enough (but still valid), this provider may view the policy as constantly changing. In this case, please make sure you use the verbose/specific version of the policy. For more information about building AWS IAM policy documents with this provider, see the AWS IAM Policy Document Guide. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketPolicy` instead.
  final pulumi.Input<String?>? policy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Configuration of [replication configuration](http://docs.aws.amazon.com/AmazonS3/latest/dev/crr.html). See `replicationConfiguration` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketReplicationConfig` instead.
  final pulumi.Input<List<BucketV2ReplicationConfiguration>?>?
  replicationConfigurations,

  /// Who should bear the cost of Amazon S3 data transfer. Can be either `BucketOwner` or `Requester`. By default, the owner of the S3 bucket would incur the costs of any data transfer. See [Requester Pays Buckets](http://docs.aws.amazon.com/AmazonS3/latest/dev/RequesterPaysBuckets.html) developer guide for more information. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketRequestPaymentConfiguration` instead.
  final pulumi.Input<String?>? requestPayer,

  /// Configuration of [server-side encryption configuration](http://docs.aws.amazon.com/AmazonS3/latest/dev/bucket-encryption.html). See `serverSideEncryptionConfiguration` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketServerSideEncryptionConfiguration` instead.
  final pulumi.Input<List<BucketV2ServerSideEncryptionConfiguration>?>?
  serverSideEncryptionConfigurations,

  /// Map of tags to assign to the bucket. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration of the [S3 bucket versioning state](https://docs.aws.amazon.com/AmazonS3/latest/dev/Versioning.html). See `versioning` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketVersioning` instead.
  final pulumi.Input<List<BucketV2Versioning>?>? versionings,

  /// (**Deprecated**) Domain of the website endpoint, if the bucket is configured with a website. If not, this will be an empty string. This is used to create Route 53 alias records. Use the resource `aws.s3.BucketWebsiteConfiguration` instead.
  final pulumi.Input<String?>? websiteDomain,

  /// (**Deprecated**) Website endpoint, if the bucket is configured with a website. If not, this will be an empty string. Use the resource `aws.s3.BucketWebsiteConfiguration` instead.
  final pulumi.Input<String?>? websiteEndpoint,

  /// Configuration of the [S3 bucket website](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html). See `website` Block below for details. The provider will only perform drift detection if a configuration value is provided. Use the resource `aws.s3.BucketWebsiteConfiguration` instead.
  final pulumi.Input<List<BucketV2Website>?>? websites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerationStatus': ?accelerationStatus,
      'acl': ?acl,
      'arn': ?arn,
      'bucket': ?bucket,
      'bucketDomainName': ?bucketDomainName,
      'bucketNamespace': ?bucketNamespace,
      'bucketPrefix': ?bucketPrefix,
      'bucketRegion': ?bucketRegion,
      'bucketRegionalDomainName': ?bucketRegionalDomainName,
      'corsRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2CorsRule>,
            List<Map<String, dynamic>>
          >(
            corsRules,
            (value) =>
                pulumi.Input.encodeList<BucketV2CorsRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'forceDestroy': ?forceDestroy,
      'grants':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2Grant>,
            List<Map<String, dynamic>>
          >(
            grants,
            (value) =>
                pulumi.Input.encodeList<BucketV2Grant, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'hostedZoneId': ?hostedZoneId,
      'lifecycleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2LifecycleRule>,
            List<Map<String, dynamic>>
          >(
            lifecycleRules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2LifecycleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'loggings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2Logging>,
            List<Map<String, dynamic>>
          >(
            loggings,
            (value) =>
                pulumi.Input.encodeList<BucketV2Logging, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'objectLockConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketV2ObjectLockConfiguration,
            Map<String, dynamic>
          >(objectLockConfiguration, (value) => value.toMap()),
      'objectLockEnabled': ?objectLockEnabled,
      'policy': ?policy,
      'region': ?region,
      'replicationConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2ReplicationConfiguration>,
            List<Map<String, dynamic>>
          >(
            replicationConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ReplicationConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requestPayer': ?requestPayer,
      'serverSideEncryptionConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2ServerSideEncryptionConfiguration>,
            List<Map<String, dynamic>>
          >(
            serverSideEncryptionConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2ServerSideEncryptionConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'versionings':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2Versioning>,
            List<Map<String, dynamic>>
          >(
            versionings,
            (value) =>
                pulumi.Input.encodeList<
                  BucketV2Versioning,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'websiteDomain': ?websiteDomain,
      'websiteEndpoint': ?websiteEndpoint,
      'websites':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketV2Website>,
            List<Map<String, dynamic>>
          >(
            websites,
            (value) =>
                pulumi.Input.encodeList<BucketV2Website, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerationStatus: pulumi.decodeOptionalInput(
        map['accelerationStatus'],
        pulumi.decodeString,
      ),
      acl: pulumi.decodeOptionalInput(map['acl'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      bucketDomainName: pulumi.decodeOptionalInput(
        map['bucketDomainName'],
        pulumi.decodeString,
      ),
      bucketNamespace: pulumi.decodeOptionalInput(
        map['bucketNamespace'],
        pulumi.decodeString,
      ),
      bucketPrefix: pulumi.decodeOptionalInput(
        map['bucketPrefix'],
        pulumi.decodeString,
      ),
      bucketRegion: pulumi.decodeOptionalInput(
        map['bucketRegion'],
        pulumi.decodeString,
      ),
      bucketRegionalDomainName: pulumi.decodeOptionalInput(
        map['bucketRegionalDomainName'],
        pulumi.decodeString,
      ),
      corsRules: pulumi.decodeOptionalInput(
        map['corsRules'],
        (value) => pulumi.decodeObjectList(value, BucketV2CorsRule.fromMap),
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      grants: pulumi.decodeOptionalInput(
        map['grants'],
        (value) => pulumi.decodeObjectList(value, BucketV2Grant.fromMap),
      ),
      hostedZoneId: pulumi.decodeOptionalInput(
        map['hostedZoneId'],
        pulumi.decodeString,
      ),
      lifecycleRules: pulumi.decodeOptionalInput(
        map['lifecycleRules'],
        (value) =>
            pulumi.decodeObjectList(value, BucketV2LifecycleRule.fromMap),
      ),
      loggings: pulumi.decodeOptionalInput(
        map['loggings'],
        (value) => pulumi.decodeObjectList(value, BucketV2Logging.fromMap),
      ),
      objectLockConfiguration: pulumi.decodeOptionalObjectInput(
        map['objectLockConfiguration'],
        BucketV2ObjectLockConfiguration.fromMap,
      ),
      objectLockEnabled: pulumi.decodeOptionalInput(
        map['objectLockEnabled'],
        pulumi.decodeBool,
      ),
      policy: pulumi.decodeOptionalInput(map['policy'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      replicationConfigurations: pulumi.decodeOptionalInput(
        map['replicationConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ReplicationConfiguration.fromMap,
        ),
      ),
      requestPayer: pulumi.decodeOptionalInput(
        map['requestPayer'],
        pulumi.decodeString,
      ),
      serverSideEncryptionConfigurations: pulumi.decodeOptionalInput(
        map['serverSideEncryptionConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          BucketV2ServerSideEncryptionConfiguration.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      versionings: pulumi.decodeOptionalInput(
        map['versionings'],
        (value) => pulumi.decodeObjectList(value, BucketV2Versioning.fromMap),
      ),
      websiteDomain: pulumi.decodeOptionalInput(
        map['websiteDomain'],
        pulumi.decodeString,
      ),
      websiteEndpoint: pulumi.decodeOptionalInput(
        map['websiteEndpoint'],
        pulumi.decodeString,
      ),
      websites: pulumi.decodeOptionalInput(
        map['websites'],
        (value) => pulumi.decodeObjectList(value, BucketV2Website.fromMap),
      ),
    );
  }
}
