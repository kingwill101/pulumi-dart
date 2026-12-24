// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Entity Uptime.
class const EntityUptimeResponse({
  /// Gets the days per month.
  final pulumi.Input<int?>? daysPerMonth,

  /// Gets the hours per day.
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
