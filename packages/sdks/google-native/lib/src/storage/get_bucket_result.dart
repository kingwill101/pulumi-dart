// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_access_control_response.dart';
import 'bucket_autoclass_response.dart';
import 'bucket_billing_response.dart';
import 'bucket_cors_item_response.dart';
import 'bucket_custom_placement_config_response.dart';
import 'bucket_encryption_response.dart';
import 'bucket_iam_configuration_response.dart';
import 'bucket_lifecycle_response.dart';
import 'bucket_logging_response.dart';
import 'bucket_object_retention_response.dart';
import 'bucket_owner_response.dart';
import 'bucket_retention_policy_response.dart';
import 'bucket_soft_delete_policy_response.dart';
import 'bucket_versioning_response.dart';
import 'bucket_website_response.dart';
import 'object_access_control_response.dart';

/// Result data returned by getBucket.
class const GetBucketResult({
  /// Access controls on the bucket.
  final List<BucketAccessControlResponse>? acl,

  /// The bucket's Autoclass configuration.
  final BucketAutoclassResponse? autoclass,

  /// The bucket's billing configuration.
  final BucketBillingResponse? billing,

  /// The bucket's Cross-Origin Resource Sharing (CORS) configuration.
  final List<BucketCorsItemResponse>? cors,

  /// The bucket's custom placement configuration for Custom Dual Regions.
  final BucketCustomPlacementConfigResponse? customPlacementConfig,

  /// The default value for event-based hold on newly created objects in this bucket. Event-based hold is a way to retain objects indefinitely until an event occurs, signified by the hold's release. After being released, such objects will be subject to bucket-level retention (if any). One sample use case of this flag is for banks to hold loan documents for at least 3 years after loan is paid in full. Here, bucket-level retention is 3 years and the event is loan being paid in full. In this example, these objects will be held intact for any number of years until the event has occurred (event-based hold on the object is released) and then 3 more years after that. That means retention duration of the objects begins from the moment event-based hold transitioned from true to false. Objects under event-based hold cannot be deleted, overwritten or archived until the hold is removed.
  final bool? defaultEventBasedHold,

  /// Default access controls to apply to new objects when no ACL is provided.
  final List<ObjectAccessControlResponse>? defaultObjectAcl,

  /// Encryption configuration for a bucket.
  final BucketEncryptionResponse? encryption,

  /// HTTP 1.1 Entity tag for the bucket.
  final String? etag,

  /// The bucket's IAM configuration.
  final BucketIamConfigurationResponse? iamConfiguration,

  /// The kind of item this is. For buckets, this is always storage#bucket.
  final String? kind,

  /// User-provided labels, in key/value pairs.
  final Map<String, String>? labels,

  /// The bucket's lifecycle configuration. See lifecycle management for more information.
  final BucketLifecycleResponse? lifecycle,

  /// The location of the bucket. Object data for objects in the bucket resides in physical storage within this region. Defaults to US. See the developer's guide for the authoritative list.
  final String? location,

  /// The type of the bucket location.
  final String? locationType,

  /// The bucket's logging configuration, which defines the destination bucket and optional name prefix for the current bucket's logs.
  final BucketLoggingResponse? logging,

  /// The metadata generation of this bucket.
  final String? metageneration,

  /// The name of the bucket.
  final String? name,

  /// The bucket's object retention config.
  final BucketObjectRetentionResponse? objectRetention,

  /// The owner of the bucket. This is always the project team's owner group.
  final BucketOwnerResponse? owner,

  /// The project number of the project the bucket belongs to.
  final String? projectNumber,

  /// The bucket's retention policy. The retention policy enforces a minimum retention time for all objects contained in the bucket, based on their creation time. Any attempt to overwrite or delete objects younger than the retention period will result in a PERMISSION_DENIED error. An unlocked retention policy can be modified or removed from the bucket via a storage.buckets.update operation. A locked retention policy cannot be removed or shortened in duration for the lifetime of the bucket. Attempting to remove or decrease period of a locked retention policy will result in a PERMISSION_DENIED error.
  final BucketRetentionPolicyResponse? retentionPolicy,

  /// The Recovery Point Objective (RPO) of this bucket. Set to ASYNC_TURBO to turn on Turbo Replication on a bucket.
  final String? rpo,

  /// Reserved for future use.
  final bool? satisfiesPZS,

  /// The URI of this bucket.
  final String? selfLink,

  /// The bucket's soft delete policy, which defines the period of time that soft-deleted objects will be retained, and cannot be permanently deleted.
  final BucketSoftDeletePolicyResponse? softDeletePolicy,

  /// The bucket's default storage class, used whenever no storageClass is specified for a newly-created object. This defines how objects in the bucket are stored and determines the SLA and the cost of storage. Values include MULTI_REGIONAL, REGIONAL, STANDARD, NEARLINE, COLDLINE, ARCHIVE, and DURABLE_REDUCED_AVAILABILITY. If this value is not specified when the bucket is created, it will default to STANDARD. For more information, see storage classes.
  final String? storageClass,

  /// The creation time of the bucket in RFC 3339 format.
  final String? timeCreated,

  /// The modification time of the bucket in RFC 3339 format.
  final String? updated,

  /// The bucket's versioning configuration.
  final BucketVersioningResponse? versioning,

  /// The bucket's website configuration, controlling how the service behaves when accessing bucket contents as a web site. See the Static Website Examples for more information.
  final BucketWebsiteResponse? website,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl': ?switch (acl) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            BucketAccessControlResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'autoclass': ?autoclass?.toMap(),
      'billing': ?billing?.toMap(),
      'cors': ?switch (cors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<BucketCorsItemResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'customPlacementConfig': ?customPlacementConfig?.toMap(),
      'defaultEventBasedHold': ?defaultEventBasedHold,
      'defaultObjectAcl': ?switch (defaultObjectAcl) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            ObjectAccessControlResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'encryption': ?encryption?.toMap(),
      'etag': ?etag,
      'iamConfiguration': ?iamConfiguration?.toMap(),
      'kind': ?kind,
      'labels': ?labels,
      'lifecycle': ?lifecycle?.toMap(),
      'location': ?location,
      'locationType': ?locationType,
      'logging': ?logging?.toMap(),
      'metageneration': ?metageneration,
      'name': ?name,
      'objectRetention': ?objectRetention?.toMap(),
      'owner': ?owner?.toMap(),
      'projectNumber': ?projectNumber,
      'retentionPolicy': ?retentionPolicy?.toMap(),
      'rpo': ?rpo,
      'satisfiesPZS': ?satisfiesPZS,
      'selfLink': ?selfLink,
      'softDeletePolicy': ?softDeletePolicy?.toMap(),
      'storageClass': ?storageClass,
      'timeCreated': ?timeCreated,
      'updated': ?updated,
      'versioning': ?versioning?.toMap(),
      'website': ?website?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acl: pulumi.decodeOptional(
        map['acl'],
        (value) =>
            pulumi.decodeObjectList(value, BucketAccessControlResponse.fromMap),
      ),
      autoclass: pulumi.decodeNullableObject(
        map['autoclass'],
        BucketAutoclassResponse.fromMap,
      ),
      billing: pulumi.decodeNullableObject(
        map['billing'],
        BucketBillingResponse.fromMap,
      ),
      cors: pulumi.decodeOptional(
        map['cors'],
        (value) =>
            pulumi.decodeObjectList(value, BucketCorsItemResponse.fromMap),
      ),
      customPlacementConfig: pulumi.decodeNullableObject(
        map['customPlacementConfig'],
        BucketCustomPlacementConfigResponse.fromMap,
      ),
      defaultEventBasedHold: pulumi.decodeOptional(
        map['defaultEventBasedHold'],
        pulumi.decodeBool,
      ),
      defaultObjectAcl: pulumi.decodeOptional(
        map['defaultObjectAcl'],
        (value) =>
            pulumi.decodeObjectList(value, ObjectAccessControlResponse.fromMap),
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        BucketEncryptionResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      iamConfiguration: pulumi.decodeNullableObject(
        map['iamConfiguration'],
        BucketIamConfigurationResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifecycle: pulumi.decodeNullableObject(
        map['lifecycle'],
        BucketLifecycleResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      locationType: pulumi.decodeOptional(
        map['locationType'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeNullableObject(
        map['logging'],
        BucketLoggingResponse.fromMap,
      ),
      metageneration: pulumi.decodeOptional(
        map['metageneration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      objectRetention: pulumi.decodeNullableObject(
        map['objectRetention'],
        BucketObjectRetentionResponse.fromMap,
      ),
      owner: pulumi.decodeNullableObject(
        map['owner'],
        BucketOwnerResponse.fromMap,
      ),
      projectNumber: pulumi.decodeOptional(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeNullableObject(
        map['retentionPolicy'],
        BucketRetentionPolicyResponse.fromMap,
      ),
      rpo: pulumi.decodeOptional(map['rpo'], pulumi.decodeString),
      satisfiesPZS: pulumi.decodeOptional(
        map['satisfiesPZS'],
        pulumi.decodeBool,
      ),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      softDeletePolicy: pulumi.decodeNullableObject(
        map['softDeletePolicy'],
        BucketSoftDeletePolicyResponse.fromMap,
      ),
      storageClass: pulumi.decodeOptional(
        map['storageClass'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
      versioning: pulumi.decodeNullableObject(
        map['versioning'],
        BucketVersioningResponse.fromMap,
      ),
      website: pulumi.decodeNullableObject(
        map['website'],
        BucketWebsiteResponse.fromMap,
      ),
    );
  }
}
