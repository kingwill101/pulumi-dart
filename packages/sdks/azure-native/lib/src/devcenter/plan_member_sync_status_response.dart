// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'error_detail_response.dart';

/// The sync status of the plan member.
class const PlanMemberSyncStatusResponse({
  /// Error response describing why the sync failed.
  final pulumi.Input<ErrorDetailResponse?>? lastSyncError,

  /// When the plan member was last synced.
  required final pulumi.Input<String> lastSyncTime,

  /// The synchronization state of the plan member.
  required final pulumi.Input<String> syncState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastSyncError':
          ?pulumi.Input.mapOptionalInputValue<
            ErrorDetailResponse,
            Map<String, dynamic>
          >(lastSyncError, (value) => value.toMap()),
      'lastSyncTime': lastSyncTime,
      'syncState': syncState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSyncError: pulumi.decodeOptionalObjectInput(
        map['lastSyncError'],
        ErrorDetailResponse.fromMap,
      ),
      lastSyncTime: pulumi.decodeInput(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
      syncState: pulumi.decodeInput(map['syncState'], pulumi.decodeString),
    );
  }
}
