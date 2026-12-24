// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EligibleRoleAssignmentScheduleExpiration({
  /// The duration of the role assignment in days. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? durationDays,

  /// The duration of the role assignment in hours. Changing this forces a new resource to be created.
  final pulumi.Input<int?>? durationHours,

  /// The end date/time of the role assignment. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** Only one of `durationDays`, `durationHours` or `endDateTime` should be specified.
  final pulumi.Input<String?>? endDateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationDays': ?durationDays,
      'durationHours': ?durationHours,
      'endDateTime': ?endDateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationDays: pulumi.decodeOptionalInput(
        map['durationDays'],
        pulumi.decodeInt,
      ),
      durationHours: pulumi.decodeOptionalInput(
        map['durationHours'],
        pulumi.decodeInt,
      ),
      endDateTime: pulumi.decodeOptionalInput(
        map['endDateTime'],
        pulumi.decodeString,
      ),
    );
  }
}
