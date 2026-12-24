// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Expiration of the role eligibility schedule
class const RoleEligibilityScheduleRequestPropertiesResponseExpiration({
  /// Duration of the role eligibility schedule in TimeSpan.
  final pulumi.Input<String?>? duration,

  /// End DateTime of the role eligibility schedule.
  final pulumi.Input<String?>? endDateTime,

  /// Type of the role eligibility schedule expiration
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration': ?duration,
      'endDateTime': ?endDateTime,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalInput(
        map['duration'],
        pulumi.decodeString,
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
