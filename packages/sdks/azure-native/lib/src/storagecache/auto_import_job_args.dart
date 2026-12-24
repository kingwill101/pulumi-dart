// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_storagecache_auto_import_job_args_doc}
/// The set of arguments for AutoImportJob.
/// {@endtemplate}
/// {@macro pulumi_storagecache_auto_import_job_args_doc}
class AutoImportJobArgs {
  /// The administrative status of the auto import job. Possible values: 'Enable', 'Disable'. Passing in a value of 'Disable' will disable the current active auto import job. By default it is set to 'Enable'.
  final pulumi.Input<dynamic>? adminStatus;

  /// Name for the AML file system. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  final pulumi.Input<String> amlFilesystemName;

  /// Name for the auto import job. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  final pulumi.Input<String?>? autoImportJobName;

  /// An array of blob paths/prefixes that get auto imported to the cluster namespace. It has '/' as the default value. Number of maximum allowed paths is 100.
  final pulumi.Input<List<String>?>? autoImportPrefixes;

  /// How the auto import job will handle conflicts. For example, if the auto import job is trying to bring in a directory, but a file is at that path, how it handles it. Fail indicates that the auto import job should stop immediately and not do anything with the conflict. Skip indicates that it should pass over the conflict. OverwriteIfDirty causes the auto import job to delete and re-import the file or directory if it is a conflicting type, is dirty, or is currently released. OverwriteAlways extends OverwriteIfDirty to include releasing files that had been restored but were not dirty. Please reference https://learn.microsoft.com/en-us/azure/azure-managed-lustre/blob-integration#conflict-resolution-mode for a thorough explanation of these resolution modes.
  final pulumi.Input<dynamic>? conflictResolutionMode;

  /// Whether or not to enable deletions during auto import. This only affects overwrite-dirty.
  final pulumi.Input<bool?>? enableDeletions;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Total non-conflict-oriented errors (e.g., OS errors) Import will tolerate before exiting with failure. -1 means infinite. 0 means exit immediately on any error.
  final pulumi.Input<double?>? maximumErrors;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [AutoImportJobArgs].
  /// [adminStatus] The administrative status of the auto import job. Possible values: 'Enable', 'Disable'. Passing in a value of 'Disable' will disable the current active auto import job. By default it is set to 'Enable'.
  /// [amlFilesystemName] Name for the AML file system. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  /// [autoImportJobName] Name for the auto import job. Allows alphanumerics, underscores, and hyphens. Start and end with alphanumeric.
  /// [autoImportPrefixes] An array of blob paths/prefixes that get auto imported to the cluster namespace. It has '/' as the default value. Number of maximum allowed paths is 100.
  /// [conflictResolutionMode] How the auto import job will handle conflicts. For example, if the auto import job is trying to bring in a directory, but a file is at that path, how it handles it. Fail indicates that the auto import job should stop immediately and not do anything with the conflict. Skip indicates that it should pass over the conflict. OverwriteIfDirty causes the auto import job to delete and re-import the file or directory if it is a conflicting type, is dirty, or is currently released. OverwriteAlways extends OverwriteIfDirty to include releasing files that had been restored but were not dirty. Please reference https://learn.microsoft.com/en-us/azure/azure-managed-lustre/blob-integration#conflict-resolution-mode for a thorough explanation of these resolution modes.
  /// [enableDeletions] Whether or not to enable deletions during auto import. This only affects overwrite-dirty.
  /// [location] The geo-location where the resource lives
  /// [maximumErrors] Total non-conflict-oriented errors (e.g., OS errors) Import will tolerate before exiting with failure. -1 means infinite. 0 means exit immediately on any error.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [tags] Resource tags.
  new({
    pulumi.Input<dynamic>? adminStatus,
    required this.amlFilesystemName,
    this.autoImportJobName,
    this.autoImportPrefixes,
    pulumi.Input<dynamic>? conflictResolutionMode,
    pulumi.Input<bool?>? enableDeletions,
    this.location,
    this.maximumErrors,
    required this.resourceGroupName,
    this.tags,
  }) : adminStatus = adminStatus ?? pulumi.Input.fromValue('Enable'),
       conflictResolutionMode =
           conflictResolutionMode ?? pulumi.Input.fromValue('Skip'),
       enableDeletions = enableDeletions ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminStatus': ?adminStatus,
      'amlFilesystemName': amlFilesystemName,
      'autoImportJobName': ?autoImportJobName,
      'autoImportPrefixes': ?autoImportPrefixes,
      'conflictResolutionMode': ?conflictResolutionMode,
      'enableDeletions': ?enableDeletions,
      'location': ?location,
      'maximumErrors': ?maximumErrors,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminStatus: pulumi.decodeOptionalInput(
        map['adminStatus'],
        (value) => value,
      ),
      amlFilesystemName: pulumi.decodeInput(
        map['amlFilesystemName'],
        pulumi.decodeString,
      ),
      autoImportJobName: pulumi.decodeOptionalInput(
        map['autoImportJobName'],
        pulumi.decodeString,
      ),
      autoImportPrefixes: pulumi.decodeOptionalInput(
        map['autoImportPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      conflictResolutionMode: pulumi.decodeOptionalInput(
        map['conflictResolutionMode'],
        (value) => value,
      ),
      enableDeletions: pulumi.decodeOptionalInput(
        map['enableDeletions'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      maximumErrors: pulumi.decodeOptionalInput(
        map['maximumErrors'],
        pulumi.decodeNumber,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
