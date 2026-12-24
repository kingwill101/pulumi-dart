// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_insights_dataset_config_exclude_cloud_storage_bucket.dart';
import 'get_insights_dataset_config_exclude_cloud_storage_location.dart';
import 'get_insights_dataset_config_identity.dart';
import 'get_insights_dataset_config_include_cloud_storage_bucket.dart';
import 'get_insights_dataset_config_include_cloud_storage_location.dart';
import 'get_insights_dataset_config_link.dart';
import 'get_insights_dataset_config_source_folder.dart';
import 'get_insights_dataset_config_source_project.dart';

/// Result data returned by getInsightsDatasetConfig.
class const GetInsightsDatasetConfigResult({
  final int? activityDataRetentionPeriodDays,
  final String? createTime,
  final String? datasetConfigId,
  final String? datasetConfigState,
  final String? deletionPolicy,
  final String? description,
  final List<GetInsightsDatasetConfigExcludeCloudStorageBucket>?
  excludeCloudStorageBuckets,
  final List<GetInsightsDatasetConfigExcludeCloudStorageLocation>?
  excludeCloudStorageLocations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final List<GetInsightsDatasetConfigIdentity>? identities,
  final List<GetInsightsDatasetConfigIncludeCloudStorageBucket>?
  includeCloudStorageBuckets,
  final List<GetInsightsDatasetConfigIncludeCloudStorageLocation>?
  includeCloudStorageLocations,
  final bool? includeNewlyCreatedBuckets,
  final bool? linkDataset,
  final List<GetInsightsDatasetConfigLink>? links,
  final String? location,
  final String? name,
  final String? organizationNumber,
  final bool? organizationScope,
  final String? project,
  final int? retentionPeriodDays,
  final List<GetInsightsDatasetConfigSourceFolder>? sourceFolders,
  final List<GetInsightsDatasetConfigSourceProject>? sourceProjects,
  final String? uid,
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityDataRetentionPeriodDays': ?activityDataRetentionPeriodDays,
      'createTime': ?createTime,
      'datasetConfigId': ?datasetConfigId,
      'datasetConfigState': ?datasetConfigState,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'excludeCloudStorageBuckets': ?switch (excludeCloudStorageBuckets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigExcludeCloudStorageBucket,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'excludeCloudStorageLocations': ?switch (excludeCloudStorageLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigExcludeCloudStorageLocation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigIdentity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'includeCloudStorageBuckets': ?switch (includeCloudStorageBuckets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigIncludeCloudStorageBucket,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'includeCloudStorageLocations': ?switch (includeCloudStorageLocations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigIncludeCloudStorageLocation,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'includeNewlyCreatedBuckets': ?includeNewlyCreatedBuckets,
      'linkDataset': ?linkDataset,
      'links': ?switch (links) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigLink,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'location': ?location,
      'name': ?name,
      'organizationNumber': ?organizationNumber,
      'organizationScope': ?organizationScope,
      'project': ?project,
      'retentionPeriodDays': ?retentionPeriodDays,
      'sourceFolders': ?switch (sourceFolders) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigSourceFolder,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'sourceProjects': ?switch (sourceProjects) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInsightsDatasetConfigSourceProject,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'uid': ?uid,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityDataRetentionPeriodDays: pulumi.decodeOptional(
        map['activityDataRetentionPeriodDays'],
        pulumi.decodeInt,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      datasetConfigId: pulumi.decodeOptional(
        map['datasetConfigId'],
        pulumi.decodeString,
      ),
      datasetConfigState: pulumi.decodeOptional(
        map['datasetConfigState'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      excludeCloudStorageBuckets: pulumi.decodeOptional(
        map['excludeCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigExcludeCloudStorageBucket.fromMap,
        ),
      ),
      excludeCloudStorageLocations: pulumi.decodeOptional(
        map['excludeCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigExcludeCloudStorageLocation.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigIdentity.fromMap,
        ),
      ),
      includeCloudStorageBuckets: pulumi.decodeOptional(
        map['includeCloudStorageBuckets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigIncludeCloudStorageBucket.fromMap,
        ),
      ),
      includeCloudStorageLocations: pulumi.decodeOptional(
        map['includeCloudStorageLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigIncludeCloudStorageLocation.fromMap,
        ),
      ),
      includeNewlyCreatedBuckets: pulumi.decodeOptional(
        map['includeNewlyCreatedBuckets'],
        pulumi.decodeBool,
      ),
      linkDataset: pulumi.decodeOptional(map['linkDataset'], pulumi.decodeBool),
      links: pulumi.decodeOptional(
        map['links'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigLink.fromMap,
        ),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      organizationNumber: pulumi.decodeOptional(
        map['organizationNumber'],
        pulumi.decodeString,
      ),
      organizationScope: pulumi.decodeOptional(
        map['organizationScope'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      retentionPeriodDays: pulumi.decodeOptional(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
      sourceFolders: pulumi.decodeOptional(
        map['sourceFolders'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigSourceFolder.fromMap,
        ),
      ),
      sourceProjects: pulumi.decodeOptional(
        map['sourceProjects'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInsightsDatasetConfigSourceProject.fromMap,
        ),
      ),
      uid: pulumi.decodeOptional(map['uid'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
