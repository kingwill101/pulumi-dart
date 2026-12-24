// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Details on the total up-time for the VM.
class const VmUptimeMachineAssessmentsV2OperationResponse({
  /// Number of days in a month for VM uptime.
  final pulumi.Input<int?>? daysPerMonth,

  /// Number of hours per day for VM uptime.
  final pulumi.Input<int?>? hoursPerDay,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'daysPerMonth': ?daysPerMonth,
      'hoursPerDay': ?hoursPerDay,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      daysPerMonth: pulumi.decodeOptionalInput(
        map['daysPerMonth'],
        pulumi.decodeInt,
      ),
      hoursPerDay: pulumi.decodeOptionalInput(
        map['hoursPerDay'],
        pulumi.decodeInt,
      ),
    );
  }
}
