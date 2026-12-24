// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterMaintenanceEvent({
  /// (Output)
  /// The time when the maintenance event request was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// The time when the maintenance event ended, either successfully or not. If
  /// the maintenance event is split into multiple maintenance windows,
  /// endTime is only updated when the whole flow ends.
  final pulumi.Input<String?>? endTime,

  /// (Output)
  /// The operation for running the maintenance event. Specified in the format
  /// projects/*/locations/*/operations/*. If the maintenance event is split
  /// into multiple operations (e.g. due to maintenance windows), the latest
  /// one is recorded.
  final pulumi.Input<String?>? operation,

  /// (Output)
  /// The schedule of the maintenance event.
  final pulumi.Input<String?>? schedule,

  /// (Output)
  /// The time when the maintenance event started.
  final pulumi.Input<String?>? startTime,

  /// (Output)
  /// Indicates the maintenance event state.
  final pulumi.Input<String?>? state,

  /// The target cluster version. For example: "1.5.0".
  final pulumi.Input<String?>? targetVersion,

  /// (Output)
  /// Indicates the maintenance event type.
  final pulumi.Input<String?>? type,

  /// (Output)
  /// The time when the maintenance event message was updated.
  final pulumi.Input<String?>? updateTime,

  /// (Output)
  /// UUID of the maintenance event.
  final pulumi.Input<String?>? uuid,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'endTime': ?endTime,
      'operation': ?operation,
      'schedule': ?schedule,
      'startTime': ?startTime,
      'state': ?state,
      'targetVersion': ?targetVersion,
      'type': ?type,
      'updateTime': ?updateTime,
      'uuid': ?uuid,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      operation: pulumi.decodeOptionalInput(
        map['operation'],
        pulumi.decodeString,
      ),
      schedule: pulumi.decodeOptionalInput(
        map['schedule'],
        pulumi.decodeString,
      ),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      targetVersion: pulumi.decodeOptionalInput(
        map['targetVersion'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      uuid: pulumi.decodeOptionalInput(map['uuid'], pulumi.decodeString),
    );
  }
}
