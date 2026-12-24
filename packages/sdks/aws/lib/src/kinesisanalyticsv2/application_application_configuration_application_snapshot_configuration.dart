// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationApplicationSnapshotConfiguration({
  /// Whether snapshots are enabled for a Flink-based application.
  required final pulumi.Input<bool> snapshotsEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'snapshotsEnabled': snapshotsEnabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      snapshotsEnabled: pulumi.decodeInput(
        map['snapshotsEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
