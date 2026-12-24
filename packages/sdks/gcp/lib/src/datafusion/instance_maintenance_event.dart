// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceMaintenanceEvent({
  /// (Output)
  /// The end time of the maintenance event provided in RFC 3339 format.
  final pulumi.Input<String?>? endTime,

  /// (Output)
  /// The start time of the maintenance event provided in RFC 3339 format.
  final pulumi.Input<String?>? startTime,

  /// (Output)
  /// The state of the maintenance event.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endTime': ?endTime,
      'startTime': ?startTime,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endTime: pulumi.decodeOptionalInput(map['endTime'], pulumi.decodeString),
      startTime: pulumi.decodeOptionalInput(
        map['startTime'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
