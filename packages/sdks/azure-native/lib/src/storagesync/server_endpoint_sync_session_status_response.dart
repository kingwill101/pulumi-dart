// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'server_endpoint_files_not_syncing_error_response.dart';

/// Sync Session status object.
class const ServerEndpointSyncSessionStatusResponse({
  /// Array of per-item errors coming from the last sync session.
  required final pulumi.Input<List<ServerEndpointFilesNotSyncingErrorResponse>>
  filesNotSyncingErrors,

  /// Sync mode
  required final pulumi.Input<String> lastSyncMode,

  /// Last sync per item error count.
  required final pulumi.Input<double> lastSyncPerItemErrorCount,

  /// Last sync result (HResult)
  required final pulumi.Input<int> lastSyncResult,

  /// Last sync success timestamp
  required final pulumi.Input<String> lastSyncSuccessTimestamp,

  /// Last sync timestamp
  required final pulumi.Input<String> lastSyncTimestamp,

  /// Count of persistent files not syncing.
  required final pulumi.Input<double> persistentFilesNotSyncingCount,

  /// Count of transient files not syncing.
  required final pulumi.Input<double> transientFilesNotSyncingCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filesNotSyncingErrors':
          pulumi.Input.mapInputValue<
            List<ServerEndpointFilesNotSyncingErrorResponse>,
            List<Map<String, dynamic>>
          >(
            filesNotSyncingErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ServerEndpointFilesNotSyncingErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastSyncMode': lastSyncMode,
      'lastSyncPerItemErrorCount': lastSyncPerItemErrorCount,
      'lastSyncResult': lastSyncResult,
      'lastSyncSuccessTimestamp': lastSyncSuccessTimestamp,
      'lastSyncTimestamp': lastSyncTimestamp,
      'persistentFilesNotSyncingCount': persistentFilesNotSyncingCount,
      'transientFilesNotSyncingCount': transientFilesNotSyncingCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filesNotSyncingErrors: pulumi.decodeInput(
        map['filesNotSyncingErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ServerEndpointFilesNotSyncingErrorResponse.fromMap,
        ),
      ),
      lastSyncMode: pulumi.decodeInput(
        map['lastSyncMode'],
        pulumi.decodeString,
      ),
      lastSyncPerItemErrorCount: pulumi.decodeInput(
        map['lastSyncPerItemErrorCount'],
        pulumi.decodeNumber,
      ),
      lastSyncResult: pulumi.decodeInput(
        map['lastSyncResult'],
        pulumi.decodeInt,
      ),
      lastSyncSuccessTimestamp: pulumi.decodeInput(
        map['lastSyncSuccessTimestamp'],
        pulumi.decodeString,
      ),
      lastSyncTimestamp: pulumi.decodeInput(
        map['lastSyncTimestamp'],
        pulumi.decodeString,
      ),
      persistentFilesNotSyncingCount: pulumi.decodeInput(
        map['persistentFilesNotSyncingCount'],
        pulumi.decodeNumber,
      ),
      transientFilesNotSyncingCount: pulumi.decodeInput(
        map['transientFilesNotSyncingCount'],
        pulumi.decodeNumber,
      ),
    );
  }
}
