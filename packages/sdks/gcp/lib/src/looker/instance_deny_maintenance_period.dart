// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_deny_maintenance_period_end_date.dart';
import 'instance_deny_maintenance_period_start_date.dart';
import 'instance_deny_maintenance_period_time.dart';

class const InstanceDenyMaintenancePeriod({
  /// Required. Start date of the deny maintenance period
  /// Structure is documented below.
  required final pulumi.Input<InstanceDenyMaintenancePeriodEndDate> endDate,

  /// Required. Start date of the deny maintenance period
  /// Structure is documented below.
  required final pulumi.Input<InstanceDenyMaintenancePeriodStartDate> startDate,

  /// Required. Start time of the window in UTC time.
  /// Structure is documented below.
  required final pulumi.Input<InstanceDenyMaintenancePeriodTime> time,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endDate':
          pulumi.Input.mapInputValue<
            InstanceDenyMaintenancePeriodEndDate,
            Map<String, dynamic>
          >(endDate, (value) => value.toMap()),
      'startDate':
          pulumi.Input.mapInputValue<
            InstanceDenyMaintenancePeriodStartDate,
            Map<String, dynamic>
          >(startDate, (value) => value.toMap()),
      'time':
          pulumi.Input.mapInputValue<
            InstanceDenyMaintenancePeriodTime,
            Map<String, dynamic>
          >(time, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endDate: pulumi.decodeObjectInput(
        map['endDate'],
        InstanceDenyMaintenancePeriodEndDate.fromMap,
      ),
      startDate: pulumi.decodeObjectInput(
        map['startDate'],
        InstanceDenyMaintenancePeriodStartDate.fromMap,
      ),
      time: pulumi.decodeObjectInput(
        map['time'],
        InstanceDenyMaintenancePeriodTime.fromMap,
      ),
    );
  }
}
