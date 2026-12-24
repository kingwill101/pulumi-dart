// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getImportJob.
class GetImportJobResult {
  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// A recent and frequently updated rate of total files, directories, and symlinks imported per second.
  final double? blobsImportedPerSecond;

  /// A recent and frequently updated rate of blobs walked per second.
  final double? blobsWalkedPerSecond;

  /// How the import job will handle conflicts. For example, if the import job is trying to bring in a directory, but a file is at that path, how it handles it. Fail indicates that the import job should stop immediately and not do anything with the conflict. Skip indicates that it should pass over the conflict. OverwriteIfDirty causes the import job to delete and re-import the file or directory if it is a conflicting type, is dirty, or was not previously imported. OverwriteAlways extends OverwriteIfDirty to include releasing files that had been restored but were not dirty. Please reference https://learn.microsoft.com/en-us/azure/azure-managed-lustre/ for a thorough explanation of these resolution modes.
  final String? conflictResolutionMode;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// An array of blob paths/prefixes that get imported into the cluster namespace. It has '/' as the default value.
  final List<String>? importPrefixes;

  /// The time of the last completed archive operation
  final String? lastCompletionTime;

  /// The time the latest archive operation started
  final String? lastStartedTime;

  /// The geo-location where the resource lives
  final String? location;

  /// Total non-conflict oriented errors the import job will tolerate before exiting with failure. -1 means infinite. 0 means exit immediately and is the default.
  final int? maximumErrors;

  /// The name of the resource
  final String? name;

  /// ARM provisioning state.
  final String? provisioningState;

  /// The state of the import job. InProgress indicates the import is still running. Canceled indicates it has been canceled by the user. Completed indicates import finished, successfully importing all discovered blobs into the Lustre namespace. CompletedPartial indicates the import finished but some blobs either were found to be conflicting and could not be imported or other errors were encountered. Failed means the import was unable to complete due to a fatal error.
  final String? state;

  /// The status message of the import job.
  final String? statusMessage;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The total blobs that have been imported since import began.
  final double? totalBlobsImported;

  /// The total blob objects walked.
  final double? totalBlobsWalked;

  /// Number of conflicts in the import job.
  final int? totalConflicts;

  /// Number of errors in the import job.
  final int? totalErrors;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetImportJobResult].
  /// [azureApiVersion] The Azure API version of the resource.
  /// [blobsImportedPerSecond] A recent and frequently updated rate of total files, directories, and symlinks imported per second.
  /// [blobsWalkedPerSecond] A recent and frequently updated rate of blobs walked per second.
  /// [conflictResolutionMode] How the import job will handle conflicts. For example, if the import job is trying to bring in a directory, but a file is at that path, how it handles it. Fail indicates that the import job should stop immediately and not do anything with the conflict. Skip indicates that it should pass over the conflict. OverwriteIfDirty causes the import job to delete and re-import the file or directory if it is a conflicting type, is dirty, or was not previously imported. OverwriteAlways extends OverwriteIfDirty to include releasing files that had been restored but were not dirty. Please reference https://learn.microsoft.com/en-us/azure/azure-managed-lustre/ for a thorough explanation of these resolution modes.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [importPrefixes] An array of blob paths/prefixes that get imported into the cluster namespace. It has '/' as the default value.
  /// [lastCompletionTime] The time of the last completed archive operation
  /// [lastStartedTime] The time the latest archive operation started
  /// [location] The geo-location where the resource lives
  /// [maximumErrors] Total non-conflict oriented errors the import job will tolerate before exiting with failure. -1 means infinite. 0 means exit immediately and is the default.
  /// [name] The name of the resource
  /// [provisioningState] ARM provisioning state.
  /// [state] The state of the import job. InProgress indicates the import is still running. Canceled indicates it has been canceled by the user. Completed indicates import finished, successfully importing all discovered blobs into the Lustre namespace. CompletedPartial indicates the import finished but some blobs either were found to be conflicting and could not be imported or other errors were encountered. Failed means the import was unable to complete due to a fatal error.
  /// [statusMessage] The status message of the import job.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [totalBlobsImported] The total blobs that have been imported since import began.
  /// [totalBlobsWalked] The total blob objects walked.
  /// [totalConflicts] Number of conflicts in the import job.
  /// [totalErrors] Number of errors in the import job.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.azureApiVersion,
    this.blobsImportedPerSecond,
    this.blobsWalkedPerSecond,
    String? conflictResolutionMode,
    this.id,
    this.importPrefixes,
    this.lastCompletionTime,
    this.lastStartedTime,
    this.location,
    int? maximumErrors,
    this.name,
    this.provisioningState,
    this.state,
    this.statusMessage,
    this.systemData,
    this.tags,
    this.totalBlobsImported,
    this.totalBlobsWalked,
    this.totalConflicts,
    this.totalErrors,
    this.type,
  }) : conflictResolutionMode = conflictResolutionMode ?? 'Fail',
       maximumErrors = maximumErrors ?? 0;

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'blobsImportedPerSecond': ?blobsImportedPerSecond,
      'blobsWalkedPerSecond': ?blobsWalkedPerSecond,
      'conflictResolutionMode': ?conflictResolutionMode,
      'id': ?id,
      'importPrefixes': ?importPrefixes,
      'lastCompletionTime': ?lastCompletionTime,
      'lastStartedTime': ?lastStartedTime,
      'location': ?location,
      'maximumErrors': ?maximumErrors,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'state': ?state,
      'statusMessage': ?statusMessage,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'totalBlobsImported': ?totalBlobsImported,
      'totalBlobsWalked': ?totalBlobsWalked,
      'totalConflicts': ?totalConflicts,
      'totalErrors': ?totalErrors,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      blobsImportedPerSecond: pulumi.decodeOptional(
        map['blobsImportedPerSecond'],
        pulumi.decodeNumber,
      ),
      blobsWalkedPerSecond: pulumi.decodeOptional(
        map['blobsWalkedPerSecond'],
        pulumi.decodeNumber,
      ),
      conflictResolutionMode: pulumi.decodeOptional(
        map['conflictResolutionMode'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      importPrefixes: pulumi.decodeOptional(
        map['importPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lastCompletionTime: pulumi.decodeOptional(
        map['lastCompletionTime'],
        pulumi.decodeString,
      ),
      lastStartedTime: pulumi.decodeOptional(
        map['lastStartedTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      maximumErrors: pulumi.decodeOptional(
        map['maximumErrors'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      statusMessage: pulumi.decodeOptional(
        map['statusMessage'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalBlobsImported: pulumi.decodeOptional(
        map['totalBlobsImported'],
        pulumi.decodeNumber,
      ),
      totalBlobsWalked: pulumi.decodeOptional(
        map['totalBlobsWalked'],
        pulumi.decodeNumber,
      ),
      totalConflicts: pulumi.decodeOptional(
        map['totalConflicts'],
        pulumi.decodeInt,
      ),
      totalErrors: pulumi.decodeOptional(map['totalErrors'], pulumi.decodeInt),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
