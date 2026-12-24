// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleBase({
  /// A system assigned id for the schedule.
  final pulumi.Input<String?>? id,

  /// The current deployment state of schedule.
  final pulumi.Input<dynamic>? provisioningStatus,

  /// Is the schedule enabled or disabled?
  final pulumi.Input<dynamic>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'provisioningStatus': ?provisioningStatus,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      provisioningStatus: pulumi.decodeOptionalInput(
        map['provisioningStatus'],
        (value) => value,
      ),
      status: pulumi.decodeOptionalInput(map['status'], (value) => value),
    );
  }
}
