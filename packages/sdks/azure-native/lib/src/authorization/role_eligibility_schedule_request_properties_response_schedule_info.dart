// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'role_eligibility_schedule_request_properties_response_expiration.dart';

/// Schedule info of the role eligibility schedule
class const RoleEligibilityScheduleRequestPropertiesResponseScheduleInfo({
  /// Expiration of the role eligibility schedule
  final pulumi.Input<
    RoleEligibilityScheduleRequestPropertiesResponseExpiration?
  >?
  expiration,

  /// Start DateTime of the role eligibility schedule.
  final pulumi.Input<String?>? startDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expiration':
          ?pulumi.Input.mapOptionalInputValue<
            RoleEligibilityScheduleRequestPropertiesResponseExpiration,
            Map<String, dynamic>
          >(expiration, (value) => value.toMap()),
      'startDateTime': ?startDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expiration: pulumi.decodeOptionalObjectInput(
        map['expiration'],
        RoleEligibilityScheduleRequestPropertiesResponseExpiration.fromMap,
      ),
      startDateTime: pulumi.decodeOptionalInput(
        map['startDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
