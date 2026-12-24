// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ReplicationSync contain information about the last replica sync to the cloud.
class const ReplicationSyncResponseVmmigrationV1alpha1({
  /// The most updated snapshot created time in the source that finished replication.
  required final pulumi.Input<String> lastSyncTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'lastSyncTime': lastSyncTime};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastSyncTime: pulumi.decodeInput(
        map['lastSyncTime'],
        pulumi.decodeString,
      ),
    );
  }
}
