// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_bucket_autoclass.dart';
import 'get_bucket_cor.dart';
import 'get_bucket_custom_placement_config.dart';
import 'get_bucket_encryption.dart';
import 'get_bucket_hierarchical_namespace.dart';
import 'get_bucket_ip_filter.dart';
import 'get_bucket_lifecycle_rule.dart';
import 'get_bucket_logging.dart';
import 'get_bucket_retention_policy.dart';
import 'get_bucket_soft_delete_policy.dart';
import 'get_bucket_versioning.dart';
import 'get_bucket_website.dart';

/// Result data returned by getBucket.
class const GetBucketResult({
  final List<GetBucketAutoclass>? autoclasses,
  final List<GetBucketCor>? cors,
  final List<GetBucketCustomPlacementConfig>? customPlacementConfigs,
  final bool? defaultEventBasedHold,
  final String? deletionPolicy,
  final Map<String, String>? effectiveLabels,
  final bool? enableObjectRetention,
  final List<GetBucketEncryption>? encryptions,
  final bool? forceDestroy,
  final List<GetBucketHierarchicalNamespace>? hierarchicalNamespaces,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetBucketIpFilter>? ipFilters,
  final Map<String, String>? labels,
  final List<GetBucketLifecycleRule>? lifecycleRules,
  final String? location,
  final List<GetBucketLogging>? loggings,
  final String? name,
  final String? project,
  final int? projectNumber,
  final String? publicAccessPrevention,
  final Map<String, String>? pulumiLabels,
  final bool? requesterPays,
  final List<GetBucketRetentionPolicy>? retentionPolicies,
  final String? rpo,
  final String? selfLink,
  final List<GetBucketSoftDeletePolicy>? softDeletePolicies,
  final String? storageClass,
  final String? timeCreated,
  final bool? uniformBucketLevelAccess,
  final String? updated,
  final String? url,
  final List<GetBucketVersioning>? versionings,
  final List<GetBucketWebsite>? websites,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoclasses': ?switch (autoclasses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketAutoclass, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'cors': ?switch (cors) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketCor, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'customPlacementConfigs': ?switch (customPlacementConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketCustomPlacementConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'defaultEventBasedHold': ?defaultEventBasedHold,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'enableObjectRetention': ?enableObjectRetention,
      'encryptions': ?switch (encryptions) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketEncryption, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'forceDestroy': ?forceDestroy,
      'hierarchicalNamespaces': ?switch (hierarchicalNamespaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketHierarchicalNamespace,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'ipFilters': ?switch (ipFilters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketIpFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'labels': ?labels,
      'lifecycleRules': ?switch (lifecycleRules) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketLifecycleRule, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'loggings': ?switch (loggings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketLogging, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'project': ?project,
      'projectNumber': ?projectNumber,
      'publicAccessPrevention': ?publicAccessPrevention,
      'pulumiLabels': ?pulumiLabels,
      'requesterPays': ?requesterPays,
      'retentionPolicies': ?switch (retentionPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketRetentionPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'rpo': ?rpo,
      'selfLink': ?selfLink,
      'softDeletePolicies': ?switch (softDeletePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBucketSoftDeletePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'storageClass': ?storageClass,
      'timeCreated': ?timeCreated,
      'uniformBucketLevelAccess': ?uniformBucketLevelAccess,
      'updated': ?updated,
      'url': ?url,
      'versionings': ?switch (versionings) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketVersioning, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'websites': ?switch (websites) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetBucketWebsite, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoclasses: pulumi.decodeOptional(
        map['autoclasses'],
        (value) => pulumi.decodeObjectList(value, GetBucketAutoclass.fromMap),
      ),
      cors: pulumi.decodeOptional(
        map['cors'],
        (value) => pulumi.decodeObjectList(value, GetBucketCor.fromMap),
      ),
      customPlacementConfigs: pulumi.decodeOptional(
        map['customPlacementConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketCustomPlacementConfig.fromMap,
        ),
      ),
      defaultEventBasedHold: pulumi.decodeOptional(
        map['defaultEventBasedHold'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableObjectRetention: pulumi.decodeOptional(
        map['enableObjectRetention'],
        pulumi.decodeBool,
      ),
      encryptions: pulumi.decodeOptional(
        map['encryptions'],
        (value) => pulumi.decodeObjectList(value, GetBucketEncryption.fromMap),
      ),
      forceDestroy: pulumi.decodeOptional(
        map['forceDestroy'],
        pulumi.decodeBool,
      ),
      hierarchicalNamespaces: pulumi.decodeOptional(
        map['hierarchicalNamespaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBucketHierarchicalNamespace.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipFilters: pulumi.decodeOptional(
        map['ipFilters'],
        (value) => pulumi.decodeObjectList(value, GetBucketIpFilter.fromMap),
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      lifecycleRules: pulumi.decodeOptional(
        map['lifecycleRules'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketLifecycleRule.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      loggings: pulumi.decodeOptional(
        map['loggings'],
        (value) => pulumi.decodeObjectList(value, GetBucketLogging.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      projectNumber: pulumi.decodeOptional(
        map['projectNumber'],
        pulumi.decodeInt,
      ),
      publicAccessPrevention: pulumi.decodeOptional(
        map['publicAccessPrevention'],
        pulumi.decodeString,
      ),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      requesterPays: pulumi.decodeOptional(
        map['requesterPays'],
        pulumi.decodeBool,
      ),
      retentionPolicies: pulumi.decodeOptional(
        map['retentionPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketRetentionPolicy.fromMap),
      ),
      rpo: pulumi.decodeOptional(map['rpo'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      softDeletePolicies: pulumi.decodeOptional(
        map['softDeletePolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetBucketSoftDeletePolicy.fromMap),
      ),
      storageClass: pulumi.decodeOptional(
        map['storageClass'],
        pulumi.decodeString,
      ),
      timeCreated: pulumi.decodeOptional(
        map['timeCreated'],
        pulumi.decodeString,
      ),
      uniformBucketLevelAccess: pulumi.decodeOptional(
        map['uniformBucketLevelAccess'],
        pulumi.decodeBool,
      ),
      updated: pulumi.decodeOptional(map['updated'], pulumi.decodeString),
      url: pulumi.decodeOptional(map['url'], pulumi.decodeString),
      versionings: pulumi.decodeOptional(
        map['versionings'],
        (value) => pulumi.decodeObjectList(value, GetBucketVersioning.fromMap),
      ),
      websites: pulumi.decodeOptional(
        map['websites'],
        (value) => pulumi.decodeObjectList(value, GetBucketWebsite.fromMap),
      ),
    );
  }
}
