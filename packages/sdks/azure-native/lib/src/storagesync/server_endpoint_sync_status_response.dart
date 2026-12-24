// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_endpoint_background_data_download_activity_response.dart';
import 'server_endpoint_sync_activity_status_response.dart';
import 'server_endpoint_sync_session_status_response.dart';

/// Server Endpoint sync status
class const ServerEndpointSyncStatusResponse({
  /// Background data download activity
  required final pulumi.Input<
    ServerEndpointBackgroundDataDownloadActivityResponse
  >
  backgroundDataDownloadActivity,

  /// Combined Health Status.
  required final pulumi.Input<String> combinedHealth,

  /// Download sync activity
  required final pulumi.Input<ServerEndpointSyncActivityStatusResponse>
  downloadActivity,

  /// Download Health Status.
  required final pulumi.Input<String> downloadHealth,

  /// Download Status
  required final pulumi.Input<ServerEndpointSyncSessionStatusResponse>
  downloadStatus,

  /// Last Updated Timestamp
  required final pulumi.Input<String> lastUpdatedTimestamp,

  /// Offline Data Transfer State
  required final pulumi.Input<String> offlineDataTransferStatus,

  /// Sync activity
  required final pulumi.Input<String> syncActivity,

  /// Total count of persistent files not syncing (combined upload + download).
  required final pulumi.Input<double> totalPersistentFilesNotSyncingCount,

  /// Upload sync activity
  required final pulumi.Input<ServerEndpointSyncActivityStatusResponse>
  uploadActivity,

  /// Upload Health Status.
  required final pulumi.Input<String> uploadHealth,

  /// Upload Status
  required final pulumi.Input<ServerEndpointSyncSessionStatusResponse>
  uploadStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundDataDownloadActivity':
          pulumi.Input.mapInputValue<
            ServerEndpointBackgroundDataDownloadActivityResponse,
            Map<String, dynamic>
          >(backgroundDataDownloadActivity, (value) => value.toMap()),
      'combinedHealth': combinedHealth,
      'downloadActivity':
          pulumi.Input.mapInputValue<
            ServerEndpointSyncActivityStatusResponse,
            Map<String, dynamic>
          >(downloadActivity, (value) => value.toMap()),
      'downloadHealth': downloadHealth,
      'downloadStatus':
          pulumi.Input.mapInputValue<
            ServerEndpointSyncSessionStatusResponse,
            Map<String, dynamic>
          >(downloadStatus, (value) => value.toMap()),
      'lastUpdatedTimestamp': lastUpdatedTimestamp,
      'offlineDataTransferStatus': offlineDataTransferStatus,
      'syncActivity': syncActivity,
      'totalPersistentFilesNotSyncingCount':
          totalPersistentFilesNotSyncingCount,
      'uploadActivity':
          pulumi.Input.mapInputValue<
            ServerEndpointSyncActivityStatusResponse,
            Map<String, dynamic>
          >(uploadActivity, (value) => value.toMap()),
      'uploadHealth': uploadHealth,
      'uploadStatus':
          pulumi.Input.mapInputValue<
            ServerEndpointSyncSessionStatusResponse,
            Map<String, dynamic>
          >(uploadStatus, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backgroundDataDownloadActivity: pulumi.decodeObjectInput(
        map['backgroundDataDownloadActivity'],
        ServerEndpointBackgroundDataDownloadActivityResponse.fromMap,
      ),
      combinedHealth: pulumi.decodeInput(
        map['combinedHealth'],
        pulumi.decodeString,
      ),
      downloadActivity: pulumi.decodeObjectInput(
        map['downloadActivity'],
        ServerEndpointSyncActivityStatusResponse.fromMap,
      ),
      downloadHealth: pulumi.decodeInput(
        map['downloadHealth'],
        pulumi.decodeString,
      ),
      downloadStatus: pulumi.decodeObjectInput(
        map['downloadStatus'],
        ServerEndpointSyncSessionStatusResponse.fromMap,
      ),
      lastUpdatedTimestamp: pulumi.decodeInput(
        map['lastUpdatedTimestamp'],
        pulumi.decodeString,
      ),
      offlineDataTransferStatus: pulumi.decodeInput(
        map['offlineDataTransferStatus'],
        pulumi.decodeString,
      ),
      syncActivity: pulumi.decodeInput(
        map['syncActivity'],
        pulumi.decodeString,
      ),
      totalPersistentFilesNotSyncingCount: pulumi.decodeInput(
        map['totalPersistentFilesNotSyncingCount'],
        pulumi.decodeNumber,
      ),
      uploadActivity: pulumi.decodeObjectInput(
        map['uploadActivity'],
        ServerEndpointSyncActivityStatusResponse.fromMap,
      ),
      uploadHealth: pulumi.decodeInput(
        map['uploadHealth'],
        pulumi.decodeString,
      ),
      uploadStatus: pulumi.decodeObjectInput(
        map['uploadStatus'],
        ServerEndpointSyncSessionStatusResponse.fromMap,
      ),
    );
  }
}
