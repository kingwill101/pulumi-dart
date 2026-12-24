// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ScheduleBaseResponse({
  /// A system assigned id for the schedule.
  final pulumi.Input<String?>? id,

  /// The current deployment state of schedule.
  final pulumi.Input<String?>? provisioningStatus,

  /// Is the schedule enabled or disabled?
  final pulumi.Input<String?>? status,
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
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
