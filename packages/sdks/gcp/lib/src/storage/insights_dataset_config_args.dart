// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insights_dataset_config_exclude_cloud_storage_buckets.dart';
import 'insights_dataset_config_exclude_cloud_storage_locations.dart';
import 'insights_dataset_config_identity.dart';
import 'insights_dataset_config_include_cloud_storage_buckets.dart';
import 'insights_dataset_config_include_cloud_storage_locations.dart';
import 'insights_dataset_config_source_folders.dart';
import 'insights_dataset_config_source_projects.dart';

/// {@template pulumi_storage_insights_dataset_config_insights_dataset_config_args_doc}
/// The set of arguments for InsightsDatasetConfig.
/// {@endtemplate}
/// {@macro pulumi_storage_insights_dataset_config_insights_dataset_config_args_doc}
class const InsightsDatasetConfigArgs({
  /// Number of days of activity data that must be retained. If not specified, retentionPeriodDays will be used. Set to 0 to turn off the activity data.
  final pulumi.Input<int?>? activityDataRetentionPeriodDays,

  /// The user-defined ID of the DatasetConfig
  required final pulumi.Input<String> datasetConfigId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// An optional user-provided description for the dataset configuration with a maximum length of 256 characters.
  final pulumi.Input<String?>? description,

  /// Defined the options for excluding cloud storage buckets for the DatasetConfig.
  /// Structure is documented below.
  final pulumi.Input<InsightsDatasetConfigExcludeCloudStorageBuckets?>?
  excludeCloudStorageBuckets,

  /// Defines the options for excluding cloud storage locations for the DatasetConfig.
  /// Structure is documented below.
  final pulumi.Input<InsightsDatasetConfigExcludeCloudStorageLocations?>?
  excludeCloudStorageLocations,

  /// Identity used by DatasetConfig.
  /// Structure is documented below.
  required final pulumi.Input<InsightsDatasetConfigIdentity> identity,

  /// Defines the options for including cloud storage buckets for the DatasetConfig.
  /// Structure is documented below.
  final pulumi.Input<InsightsDatasetConfigIncludeCloudStorageBuckets?>?
  includeCloudStorageBuckets,

  /// Defines the options for including cloud storage locations for the DatasetConfig.
  /// Structure is documented below.
  final pulumi.Input<InsightsDatasetConfigIncludeCloudStorageLocations?>?
  includeCloudStorageLocations,

  /// If set to true, the request includes all the newly created buckets in the dataset that meet the inclusion and exclusion rules.
  final pulumi.Input<bool?>? includeNewlyCreatedBuckets,

  /// A boolean terraform only flag to link/unlink dataset.
  ///
  /// Setting this field to true while creation will automatically link the created dataset as an additional functionality.
  /// &gt; **Note** A dataset config resource can only be destroyed once it is unlinked,
  /// so users must set this field to false to unlink the dataset and destroy the dataset config resource.
  final pulumi.Input<bool?>? linkDataset,

  /// The location of the DatasetConfig.
  required final pulumi.Input<String> location,

  /// Organization resource ID that the source projects should belong to.
  /// Projects that do not belong to the provided organization are not considered when creating the dataset.
  final pulumi.Input<String?>? organizationNumber,

  /// Defines the options for providing a source organization for the DatasetConfig.
  final pulumi.Input<bool?>? organizationScope,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Number of days of history that must be retained.
  required final pulumi.Input<int> retentionPeriodDays,

  /// Defines the options for providing source folders for the DatasetConfig.
  /// Structure is documented below.
  final pulumi.Input<InsightsDatasetConfigSourceFolders?>? sourceFolders,

  /// Defines the options for providing source projects for the DatasetConfig.
  /// Structure is documented below.
  final pulumi.Input<InsightsDatasetConfigSourceProjects?>? sourceProjects,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activityDataRetentionPeriodDays': ?activityDataRetentionPeriodDays,
      'datasetConfigId': datasetConfigId,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'excludeCloudStorageBuckets':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsDatasetConfigExcludeCloudStorageBuckets,
            Map<String, dynamic>
          >(excludeCloudStorageBuckets, (value) => value.toMap()),
      'excludeCloudStorageLocations':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsDatasetConfigExcludeCloudStorageLocations,
            Map<String, dynamic>
          >(excludeCloudStorageLocations, (value) => value.toMap()),
      'identity':
          pulumi.Input.mapInputValue<
            InsightsDatasetConfigIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'includeCloudStorageBuckets':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsDatasetConfigIncludeCloudStorageBuckets,
            Map<String, dynamic>
          >(includeCloudStorageBuckets, (value) => value.toMap()),
      'includeCloudStorageLocations':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsDatasetConfigIncludeCloudStorageLocations,
            Map<String, dynamic>
          >(includeCloudStorageLocations, (value) => value.toMap()),
      'includeNewlyCreatedBuckets': ?includeNewlyCreatedBuckets,
      'linkDataset': ?linkDataset,
      'location': location,
      'organizationNumber': ?organizationNumber,
      'organizationScope': ?organizationScope,
      'project': ?project,
      'retentionPeriodDays': retentionPeriodDays,
      'sourceFolders':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsDatasetConfigSourceFolders,
            Map<String, dynamic>
          >(sourceFolders, (value) => value.toMap()),
      'sourceProjects':
          ?pulumi.Input.mapOptionalInputValue<
            InsightsDatasetConfigSourceProjects,
            Map<String, dynamic>
          >(sourceProjects, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activityDataRetentionPeriodDays: pulumi.decodeOptionalInput(
        map['activityDataRetentionPeriodDays'],
        pulumi.decodeInt,
      ),
      datasetConfigId: pulumi.decodeInput(
        map['datasetConfigId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      excludeCloudStorageBuckets: pulumi.decodeOptionalObjectInput(
        map['excludeCloudStorageBuckets'],
        InsightsDatasetConfigExcludeCloudStorageBuckets.fromMap,
      ),
      excludeCloudStorageLocations: pulumi.decodeOptionalObjectInput(
        map['excludeCloudStorageLocations'],
        InsightsDatasetConfigExcludeCloudStorageLocations.fromMap,
      ),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        InsightsDatasetConfigIdentity.fromMap,
      ),
      includeCloudStorageBuckets: pulumi.decodeOptionalObjectInput(
        map['includeCloudStorageBuckets'],
        InsightsDatasetConfigIncludeCloudStorageBuckets.fromMap,
      ),
      includeCloudStorageLocations: pulumi.decodeOptionalObjectInput(
        map['includeCloudStorageLocations'],
        InsightsDatasetConfigIncludeCloudStorageLocations.fromMap,
      ),
      includeNewlyCreatedBuckets: pulumi.decodeOptionalInput(
        map['includeNewlyCreatedBuckets'],
        pulumi.decodeBool,
      ),
      linkDataset: pulumi.decodeOptionalInput(
        map['linkDataset'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      organizationNumber: pulumi.decodeOptionalInput(
        map['organizationNumber'],
        pulumi.decodeString,
      ),
      organizationScope: pulumi.decodeOptionalInput(
        map['organizationScope'],
        pulumi.decodeBool,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      retentionPeriodDays: pulumi.decodeInput(
        map['retentionPeriodDays'],
        pulumi.decodeInt,
      ),
      sourceFolders: pulumi.decodeOptionalObjectInput(
        map['sourceFolders'],
        InsightsDatasetConfigSourceFolders.fromMap,
      ),
      sourceProjects: pulumi.decodeOptionalObjectInput(
        map['sourceProjects'],
        InsightsDatasetConfigSourceProjects.fromMap,
      ),
    );
  }
}
