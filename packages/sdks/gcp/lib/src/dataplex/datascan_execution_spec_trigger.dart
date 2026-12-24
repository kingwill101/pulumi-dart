// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'datascan_execution_spec_trigger_one_time.dart';
import 'datascan_execution_spec_trigger_schedule.dart';

class const DatascanExecutionSpecTrigger({
  /// The scan runs once via dataScans.run API.
  final pulumi.Input<Map<String, dynamic>?>? onDemand,

  /// The scan runs once upon DataScan creation.
  /// Structure is documented below.
  final pulumi.Input<DatascanExecutionSpecTriggerOneTime?>? oneTime,

  /// The scan is scheduled to run periodically.
  /// Structure is documented below.
  final pulumi.Input<DatascanExecutionSpecTriggerSchedule?>? schedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'onDemand': ?onDemand,
      'oneTime':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanExecutionSpecTriggerOneTime,
            Map<String, dynamic>
          >(oneTime, (value) => value.toMap()),
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            DatascanExecutionSpecTriggerSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      onDemand: pulumi.decodeOptionalInput(
        map['onDemand'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      oneTime: pulumi.decodeOptionalObjectInput(
        map['oneTime'],
        DatascanExecutionSpecTriggerOneTime.fromMap,
      ),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        DatascanExecutionSpecTriggerSchedule.fromMap,
      ),
    );
  }
}
