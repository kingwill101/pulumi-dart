// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_autoclass.dart';
import 'bucket_cor.dart';
import 'bucket_custom_placement_config.dart';
import 'bucket_encryption.dart';
import 'bucket_hierarchical_namespace.dart';
import 'bucket_ip_filter.dart';
import 'bucket_lifecycle_rule.dart';
import 'bucket_logging.dart';
import 'bucket_retention_policy.dart';
import 'bucket_soft_delete_policy.dart';
import 'bucket_versioning.dart';
import 'bucket_website.dart';

/// Input properties used for looking up and filtering Bucket resources.
class const BucketState({
  /// The bucket's [Autoclass](https://cloud.google.com/storage/docs/autoclass) configuration.  Structure is documented below.
  final pulumi.Input<BucketAutoclass?>? autoclass,

  /// The bucket's [Cross-Origin Resource Sharing (CORS)](https://www.w3.org/TR/cors/) configuration. Multiple blocks of this type are permitted. Structure is documented below.
  final pulumi.Input<List<BucketCor>?>? cors,

  /// The bucket's custom location configuration, which specifies the individual regions that comprise a dual-region bucket. If the bucket is designated a single or multi-region, the parameters are empty. Structure is documented below.
  final pulumi.Input<BucketCustomPlacementConfig?>? customPlacementConfig,

  /// Whether or not to automatically apply an eventBasedHold to new objects added to the bucket.
  final pulumi.Input<bool?>? defaultEventBasedHold,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Enables [object retention](https://cloud.google.com/storage/docs/object-lock) on a storage bucket.
  final pulumi.Input<bool?>? enableObjectRetention,

  /// The bucket's encryption configuration. Structure is documented below.
  final pulumi.Input<BucketEncryption?>? encryption,

  /// When true, before deleting a bucket, delete all objects within the bucket, or Anywhere Caches caching data for that bucket. Otherwise, buckets with objects/caches will fail. Anywhere Cache requires additional permissions to interact with and will be assumed not present when the provider is not permissioned, attempting to delete the bucket anyways. This may result in the objects in the bucket getting destroyed but not the bucket itself if there is a cache in use with the bucket. Force deletion may take a long time to delete buckets with lots of objects or with any Anywhere Caches (80m+).
  final pulumi.Input<bool?>? forceDestroy,

  /// The bucket's hierarchical namespace policy, which defines the bucket capability to handle folders in logical structure. Structure is documented below. To use this configuration, `uniformBucketLevelAccess` must be enabled on bucket.
  final pulumi.Input<BucketHierarchicalNamespace?>? hierarchicalNamespace,

  /// The bucket IP filtering configuration. Specifies the network sources that can access the bucket, as well as its underlying objects. Structure is documented below.
  final pulumi.Input<BucketIpFilter?>? ipFilter,

  /// A map of key/value label pairs to assign to the bucket.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The bucket's [Lifecycle Rules](https://cloud.google.com/storage/docs/lifecycle#configuration) configuration. Multiple blocks of this type are permitted. Structure is documented below.
  final pulumi.Input<List<BucketLifecycleRule>?>? lifecycleRules,

  /// The [GCS location](https://cloud.google.com/storage/docs/bucket-locations).
  ///
  /// - - -
  final pulumi.Input<String?>? location,

  /// The bucket's [Access & Storage Logs](https://cloud.google.com/storage/docs/access-logs) configuration. Structure is documented below.
  final pulumi.Input<BucketLogging?>? logging,

  /// The name of the bucket. Bucket names must be in lowercase and no more than 63 characters long. You can find the complete list of bucket naming rules [here](https://cloud.google.com/storage/docs/buckets#naming).
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs. If it
  /// is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The project number of the project in which the resource belongs.
  final pulumi.Input<int?>? projectNumber,

  /// Prevents public access to a bucket. Acceptable values are "inherited" or "enforced". If "inherited", the bucket uses [public access prevention](https://cloud.google.com/storage/docs/public-access-prevention) only if the bucket is subject to the public access prevention organization policy constraint. Defaults to "inherited".
  final pulumi.Input<String?>? publicAccessPrevention,

  /// The combination of labels configured directly on the resource and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Enables [Requester Pays](https://cloud.google.com/storage/docs/requester-pays) on a storage bucket.
  final pulumi.Input<bool?>? requesterPays,

  /// Configuration of the bucket's data retention policy for how long objects in the bucket should be retained. Structure is documented below.
  final pulumi.Input<BucketRetentionPolicy?>? retentionPolicy,

  /// The recovery point objective for cross-region replication of the bucket. Applicable only for dual and multi-region buckets. `"DEFAULT"` sets default replication. `"ASYNC_TURBO"` value enables turbo replication, valid for dual-region buckets only. See [Turbo Replication](https://cloud.google.com/storage/docs/managing-turbo-replication) for more information. If rpo is not specified at bucket creation, it defaults to `"DEFAULT"` for dual and multi-region buckets. **NOTE** If used with single-region bucket, It will throw an error.
  final pulumi.Input<String?>? rpo,

  /// The URI of the created resource.
  final pulumi.Input<String?>? selfLink,

  /// The bucket's soft delete policy, which defines the period of time that soft-deleted objects will be retained, and cannot be permanently deleted. If the block is not provided, Server side value will be kept which means removal of block won't generate any terraform change. Structure is documented below.
  final pulumi.Input<BucketSoftDeletePolicy?>? softDeletePolicy,

  /// The [Storage Class](https://cloud.google.com/storage/docs/storage-classes) of the new bucket. Supported values include: `STANDARD`, `MULTI_REGIONAL`, `REGIONAL`, `NEARLINE`, `COLDLINE`, `ARCHIVE`.
  final pulumi.Input<String?>? storageClass,

  /// The creation time of the bucket in RFC 3339 format.
  final pulumi.Input<String?>? timeCreated,

  /// Enables [Uniform bucket-level access](https://cloud.google.com/storage/docs/uniform-bucket-level-access) access to a bucket.
  final pulumi.Input<bool?>? uniformBucketLevelAccess,

  /// The time at which the bucket's metadata or IAM policy was last updated, in RFC 3339 format.
  final pulumi.Input<String?>? updated,

  /// The base URL of the bucket, in the format `gs://&lt;bucket-name&gt;`.
  final pulumi.Input<String?>? url,

  /// The bucket's [Versioning](https://cloud.google.com/storage/docs/object-versioning) configuration.  Structure is documented below.
  final pulumi.Input<BucketVersioning?>? versioning,

  /// Configuration if the bucket acts as a website. Structure is documented below.
  final pulumi.Input<BucketWebsite?>? website,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoclass':
          ?pulumi.Input.mapOptionalInputValue<
            BucketAutoclass,
            Map<String, dynamic>
          >(autoclass, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketCor>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) => pulumi.Input.encodeList<BucketCor, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'customPlacementConfig':
          ?pulumi.Input.mapOptionalInputValue<
            BucketCustomPlacementConfig,
            Map<String, dynamic>
          >(customPlacementConfig, (value) => value.toMap()),
      'defaultEventBasedHold': ?defaultEventBasedHold,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'enableObjectRetention': ?enableObjectRetention,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            BucketEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'forceDestroy': ?forceDestroy,
      'hierarchicalNamespace':
          ?pulumi.Input.mapOptionalInputValue<
            BucketHierarchicalNamespace,
            Map<String, dynamic>
          >(hierarchicalNamespace, (value) => value.toMap()),
      'ipFilter':
          ?pulumi.Input.mapOptionalInputValue<
            BucketIpFilter,
            Map<String, dynamic>
          >(ipFilter, (value) => value.toMap()),
      'labels': ?labels,
      'lifecycleRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketLifecycleRule>,
            List<Map<String, dynamic>>
          >(
            lifecycleRules,
            (value) =>
                pulumi.Input.encodeList<
                  BucketLifecycleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'location': ?location,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'name': ?name,
      'project': ?project,
      'projectNumber': ?projectNumber,
      'publicAccessPrevention': ?publicAccessPrevention,
      'pulumiLabels': ?pulumiLabels,
      'requesterPays': ?requesterPays,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BucketRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'rpo': ?rpo,
      'selfLink': ?selfLink,
      'softDeletePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BucketSoftDeletePolicy,
            Map<String, dynamic>
          >(softDeletePolicy, (value) => value.toMap()),
      'storageClass': ?storageClass,
      'timeCreated': ?timeCreated,
      'uniformBucketLevelAccess': ?uniformBucketLevelAccess,
      'updated': ?updated,
      'url': ?url,
      'versioning':
          ?pulumi.Input.mapOptionalInputValue<
            BucketVersioning,
            Map<String, dynamic>
          >(versioning, (value) => value.toMap()),
      'website':
          ?pulumi.Input.mapOptionalInputValue<
            BucketWebsite,
            Map<String, dynamic>
          >(website, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoclass: pulumi.decodeOptionalObjectInput(
        map['autoclass'],
        BucketAutoclass.fromMap,
      ),
      cors: pulumi.decodeOptionalInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, BucketCor.fromMap),
      ),
      customPlacementConfig: pulumi.decodeOptionalObjectInput(
        map['customPlacementConfig'],
        BucketCustomPlacementConfig.fromMap,
      ),
      defaultEventBasedHold: pulumi.decodeOptionalInput(
        map['defaultEventBasedHold'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableObjectRetention: pulumi.decodeOptionalInput(
        map['enableObjectRetention'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        BucketEncryption.fromMap,
      ),
      forceDestroy: pulumi.decodeOptionalInput(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      hierarchicalNamespace: pulumi.decodeOptionalObjectInput(
        map['hierarchicalNamespace'],
        BucketHierarchicalNamespace.fromMap,
      ),
      ipFilter: pulumi.decodeOptionalObjectInput(
        map['ipFilter'],
        BucketIpFilter.fromMap,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifecycleRules: pulumi.decodeOptionalInput(
        map['lifecycleRules'],
        (value) => pulumi.decodeObjectList(value, BucketLifecycleRule.fromMap),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        BucketLogging.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      projectNumber: pulumi.decodeOptionalInput(
        map['projectNumber'],
        pulumi.decodeInt,
      ),
      publicAccessPrevention: pulumi.decodeOptionalInput(
        map['publicAccessPrevention'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requesterPays: pulumi.decodeOptionalInput(
        map['requesterPays'],
        pulumi.decodeBool,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        BucketRetentionPolicy.fromMap,
      ),
      rpo: pulumi.decodeOptionalInput(map['rpo'], pulumi.decodeString),
      selfLink: pulumi.decodeOptionalInput(
        map['selfLink'],
        pulumi.decodeString,
      ),
      softDeletePolicy: pulumi.decodeOptionalObjectInput(
        map['softDeletePolicy'],
        BucketSoftDeletePolicy.fromMap,
      ),
      storageClass: pulumi.decodeOptionalInput(
        map['storageClass'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptionalInput(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      uniformBucketLevelAccess: pulumi.decodeOptionalInput(
        map['uniformBucketLevelAccess'],
        pulumi.decodeBool,
      ),
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
      versioning: pulumi.decodeOptionalObjectInput(
        map['versioning'],
        BucketVersioning.fromMap,
      ),
      website: pulumi.decodeOptionalObjectInput(
        map['website'],
        BucketWebsite.fromMap,
      ),
    );
  }
}
