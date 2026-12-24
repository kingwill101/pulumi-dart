// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Hourly Schedule properties used to create NetApp snapshot policy
class const ElasticSnapshotPolicyHourlyScheduleResponse({
  /// Indicates which minute snapshot should be taken
  final pulumi.Input<int?>? minute,

  /// Hourly snapshot count to keep
  final pulumi.Input<int?>? snapshotsToKeep,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'minute': ?minute,
      'snapshotsToKeep': ?snapshotsToKeep,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      minute: pulumi.decodeOptionalInput(map['minute'], pulumi.decodeInt),
      snapshotsToKeep: pulumi.decodeOptionalInput(
        map['snapshotsToKeep'],
        pulumi.decodeInt,
      ),
    );
  }
}
