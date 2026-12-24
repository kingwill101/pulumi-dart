// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'active_role_assignment_schedule_expiration.dart';

class const ActiveRoleAssignmentSchedule({
  /// An `expiration` block as defined above.
  final pulumi.Input<ActiveRoleAssignmentScheduleExpiration?>? expiration,

  /// The start date/time of the role assignment. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? startDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            ActiveRoleAssignmentScheduleExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'startDateTime': ?startDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        ActiveRoleAssignmentScheduleExpiration.fromMap,
      ),
      startDateTime: pulumi.decodeOptionalInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
