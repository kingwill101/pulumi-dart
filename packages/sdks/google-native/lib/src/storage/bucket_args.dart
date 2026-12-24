// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bucket_access_control.dart';
import 'bucket_autoclass.dart';
import 'bucket_billing.dart';
import 'bucket_cors_item.dart';
import 'bucket_custom_placement_config.dart';
import 'bucket_encryption.dart';
import 'bucket_iam_configuration.dart';
import 'bucket_lifecycle.dart';
import 'bucket_logging.dart';
import 'bucket_object_retention.dart';
import 'bucket_owner.dart';
import 'bucket_retention_policy.dart';
import 'bucket_soft_delete_policy.dart';
import 'bucket_versioning.dart';
import 'bucket_website.dart';
import 'object_access_control.dart';

/// {@template pulumi_storage_v1_bucket_args_doc}
/// The set of arguments for Bucket.
/// {@endtemplate}
/// {@macro pulumi_storage_v1_bucket_args_doc}
class const BucketArgs({
  /// Access controls on the bucket.
  final pulumi.Input<List<BucketAccessControl>?>? acl,

  /// The bucket's Autoclass configuration.
  final pulumi.Input<BucketAutoclass?>? autoclass,

  /// The bucket's billing configuration.
  final pulumi.Input<BucketBilling?>? billing,

  /// The bucket's Cross-Origin Resource Sharing (CORS) configuration.
  final pulumi.Input<List<BucketCorsItem>?>? cors,

  /// The bucket's custom placement configuration for Custom Dual Regions.
  final pulumi.Input<BucketCustomPlacementConfig?>? customPlacementConfig,

  /// The default value for event-based hold on newly created objects in this bucket. Event-based hold is a way to retain objects indefinitely until an event occurs, signified by the hold's release. After being released, such objects will be subject to bucket-level retention (if any). One sample use case of this flag is for banks to hold loan documents for at least 3 years after loan is paid in full. Here, bucket-level retention is 3 years and the event is loan being paid in full. In this example, these objects will be held intact for any number of years until the event has occurred (event-based hold on the object is released) and then 3 more years after that. That means retention duration of the objects begins from the moment event-based hold transitioned from true to false. Objects under event-based hold cannot be deleted, overwritten or archived until the hold is removed.
  final pulumi.Input<bool?>? defaultEventBasedHold,

  /// Default access controls to apply to new objects when no ACL is provided.
  final pulumi.Input<List<ObjectAccessControl>?>? defaultObjectAcl,

  /// When set to true, object retention is enabled for this bucket.
  final pulumi.Input<bool?>? enableObjectRetention,

  /// Encryption configuration for a bucket.
  final pulumi.Input<BucketEncryption?>? encryption,

  /// HTTP 1.1 Entity tag for the bucket.
  final pulumi.Input<String?>? etag,

  /// The bucket's IAM configuration.
  final pulumi.Input<BucketIamConfiguration?>? iamConfiguration,

  /// The ID of the bucket. For buckets, the id and name properties are the same.
  final pulumi.Input<String?>? id,

  /// The kind of item this is. For buckets, this is always storage#bucket.
  final pulumi.Input<String?>? kind,

  /// User-provided labels, in key/value pairs.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The bucket's lifecycle configuration. See lifecycle management for more information.
  final pulumi.Input<BucketLifecycle?>? lifecycle,

  /// The location of the bucket. Object data for objects in the bucket resides in physical storage within this region. Defaults to US. See the developer's guide for the authoritative list.
  final pulumi.Input<String?>? location,

  /// The type of the bucket location.
  final pulumi.Input<String?>? locationType,

  /// The bucket's logging configuration, which defines the destination bucket and optional name prefix for the current bucket's logs.
  final pulumi.Input<BucketLogging?>? logging,

  /// The metadata generation of this bucket.
  final pulumi.Input<String?>? metageneration,

  /// The name of the bucket.
  final pulumi.Input<String?>? name,

  /// The bucket's object retention config.
  final pulumi.Input<BucketObjectRetention?>? objectRetention,

  /// The owner of the bucket. This is always the project team's owner group.
  final pulumi.Input<BucketOwner?>? owner,

  /// Apply a predefined set of access controls to this bucket.
  final pulumi.Input<String?>? predefinedAcl,

  /// Apply a predefined set of default object access controls to this bucket.
  final pulumi.Input<String?>? predefinedDefaultObjectAcl,

  /// A valid API project identifier.
  final pulumi.Input<String?>? project,

  /// The project number of the project the bucket belongs to.
  final pulumi.Input<String?>? projectNumber,

  /// Set of properties to return. Defaults to noAcl, unless the bucket resource specifies acl or defaultObjectAcl properties, when it defaults to full.
  final pulumi.Input<String?>? projection,

  /// The bucket's retention policy. The retention policy enforces a minimum retention time for all objects contained in the bucket, based on their creation time. Any attempt to overwrite or delete objects younger than the retention period will result in a PERMISSION_DENIED error. An unlocked retention policy can be modified or removed from the bucket via a storage.buckets.update operation. A locked retention policy cannot be removed or shortened in duration for the lifetime of the bucket. Attempting to remove or decrease period of a locked retention policy will result in a PERMISSION_DENIED error.
  final pulumi.Input<BucketRetentionPolicy?>? retentionPolicy,

  /// The Recovery Point Objective (RPO) of this bucket. Set to ASYNC_TURBO to turn on Turbo Replication on a bucket.
  final pulumi.Input<String?>? rpo,

  /// Reserved for future use.
  final pulumi.Input<bool?>? satisfiesPZS,

  /// The URI of this bucket.
  final pulumi.Input<String?>? selfLink,

  /// The bucket's soft delete policy, which defines the period of time that soft-deleted objects will be retained, and cannot be permanently deleted.
  final pulumi.Input<BucketSoftDeletePolicy?>? softDeletePolicy,

  /// The bucket's default storage class, used whenever no storageClass is specified for a newly-created object. This defines how objects in the bucket are stored and determines the SLA and the cost of storage. Values include MULTI_REGIONAL, REGIONAL, STANDARD, NEARLINE, COLDLINE, ARCHIVE, and DURABLE_REDUCED_AVAILABILITY. If this value is not specified when the bucket is created, it will default to STANDARD. For more information, see storage classes.
  final pulumi.Input<String?>? storageClass,

  /// The creation time of the bucket in RFC 3339 format.
  final pulumi.Input<String?>? timeCreated,

  /// The modification time of the bucket in RFC 3339 format.
  final pulumi.Input<String?>? updated,

  /// The project to be billed for this request.
  final pulumi.Input<String?>? userProject,

  /// The bucket's versioning configuration.
  final pulumi.Input<BucketVersioning?>? versioning,

  /// The bucket's website configuration, controlling how the service behaves when accessing bucket contents as a web site. See the Static Website Examples for more information.
  final pulumi.Input<BucketWebsite?>? website,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acl':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketAccessControl>,
            List<Map<String, dynamic>>
          >(
            acl,
            (value) =>
                pulumi.Input.encodeList<
                  BucketAccessControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'autoclass':
          ?pulumi.Input.mapOptionalInputValue<
            BucketAutoclass,
            Map<String, dynamic>
          >(autoclass, (value) => value.toMap()),
      'billing':
          ?pulumi.Input.mapOptionalInputValue<
            BucketBilling,
            Map<String, dynamic>
          >(billing, (value) => value.toMap()),
      'cors':
          ?pulumi.Input.mapOptionalInputValue<
            List<BucketCorsItem>,
            List<Map<String, dynamic>>
          >(
            cors,
            (value) =>
                pulumi.Input.encodeList<BucketCorsItem, Map<String, dynamic>>(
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
      'defaultObjectAcl':
          ?pulumi.Input.mapOptionalInputValue<
            List<ObjectAccessControl>,
            List<Map<String, dynamic>>
          >(
            defaultObjectAcl,
            (value) =>
                pulumi.Input.encodeList<
                  ObjectAccessControl,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableObjectRetention': ?enableObjectRetention,
      'encryption':
          ?pulumi.Input.mapOptionalInputValue<
            BucketEncryption,
            Map<String, dynamic>
          >(encryption, (value) => value.toMap()),
      'etag': ?etag,
      'iamConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BucketIamConfiguration,
            Map<String, dynamic>
          >(iamConfiguration, (value) => value.toMap()),
      'id': ?id,
      'kind': ?kind,
      'labels': ?labels,
      'lifecycle':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLifecycle,
            Map<String, dynamic>
          >(lifecycle, (value) => value.toMap()),
      'location': ?location,
      'locationType': ?locationType,
      'logging':
          ?pulumi.Input.mapOptionalInputValue<
            BucketLogging,
            Map<String, dynamic>
          >(logging, (value) => value.toMap()),
      'metageneration': ?metageneration,
      'name': ?name,
      'objectRetention':
          ?pulumi.Input.mapOptionalInputValue<
            BucketObjectRetention,
            Map<String, dynamic>
          >(objectRetention, (value) => value.toMap()),
      'owner':
          ?pulumi.Input.mapOptionalInputValue<
            BucketOwner,
            Map<String, dynamic>
          >(owner, (value) => value.toMap()),
      'predefinedAcl': ?predefinedAcl,
      'predefinedDefaultObjectAcl': ?predefinedDefaultObjectAcl,
      'project': ?project,
      'projectNumber': ?projectNumber,
      'projection': ?projection,
      'retentionPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BucketRetentionPolicy,
            Map<String, dynamic>
          >(retentionPolicy, (value) => value.toMap()),
      'rpo': ?rpo,
      'satisfiesPZS': ?satisfiesPZS,
      'selfLink': ?selfLink,
      'softDeletePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            BucketSoftDeletePolicy,
            Map<String, dynamic>
          >(softDeletePolicy, (value) => value.toMap()),
      'storageClass': ?storageClass,
      'timeCreated': ?timeCreated,
      'updated': ?updated,
      'userProject': ?userProject,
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
      acl: pulumi.decodeOptionalInput(
        map['acl'],
        (value) => pulumi.decodeObjectList(value, BucketAccessControl.fromMap),
      ),
      autoclass: pulumi.decodeOptionalObjectInput(
        map['autoclass'],
        BucketAutoclass.fromMap,
      ),
      billing: pulumi.decodeOptionalObjectInput(
        map['billing'],
        BucketBilling.fromMap,
      ),
      cors: pulumi.decodeOptionalInput(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, BucketCorsItem.fromMap),
      ),
      customPlacementConfig: pulumi.decodeOptionalObjectInput(
        map['customPlacementConfig'],
        BucketCustomPlacementConfig.fromMap,
      ),
      defaultEventBasedHold: pulumi.decodeOptionalInput(
        map['defaultEventBasedHold'],
        pulumi.decodeBool,
      ),
      defaultObjectAcl: pulumi.decodeOptionalInput(
        map['defaultObjectAcl'],
        (value) => pulumi.decodeObjectList(value, ObjectAccessControl.fromMap),
      ),
      enableObjectRetention: pulumi.decodeOptionalInput(
        map['enableObjectRetention'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeOptionalObjectInput(
        map['encryption'],
        BucketEncryption.fromMap,
      ),
      etag: pulumi.decodeOptionalInput(map['etag'], pulumi.decodeString),
      iamConfiguration: pulumi.decodeOptionalObjectInput(
        map['iamConfiguration'],
        BucketIamConfiguration.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifecycle: pulumi.decodeOptionalObjectInput(
        map['lifecycle'],
        BucketLifecycle.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locationType: pulumi.decodeOptionalInput(
        map['locationType'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeOptionalObjectInput(
        map['logging'],
        BucketLogging.fromMap,
      ),
      metageneration: pulumi.decodeOptionalInput(
        map['metageneration'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      objectRetention: pulumi.decodeOptionalObjectInput(
        map['objectRetention'],
        BucketObjectRetention.fromMap,
      ),
      owner: pulumi.decodeOptionalObjectInput(
        map['owner'],
        BucketOwner.fromMap,
      ),
      predefinedAcl: pulumi.decodeOptionalInput(
        map['predefinedAcl'],
        pulumi.decodeString,
      ),
      predefinedDefaultObjectAcl: pulumi.decodeOptionalInput(
        map['predefinedDefaultObjectAcl'],
        pulumi.decodeString,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      projectNumber: pulumi.decodeOptionalInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      projection: pulumi.decodeOptionalInput(
        map['projection'],
        pulumi.decodeString,
      ),
      retentionPolicy: pulumi.decodeOptionalObjectInput(
        map['retentionPolicy'],
        BucketRetentionPolicy.fromMap,
      ),
      rpo: pulumi.decodeOptionalInput(map['rpo'], pulumi.decodeString),
      satisfiesPZS: pulumi.decodeOptionalInput(
        map['satisfiesPZS'],
        pulumi.decodeBool,
      ),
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
      updated: pulumi.decodeOptionalInput(map['updated'], pulumi.decodeString),
      userProject: pulumi.decodeOptionalInput(
        map['userProject'],
        pulumi.decodeString,
      ),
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
