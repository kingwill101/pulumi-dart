// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_start_stop_schedule.dart';

/// The list of schedules to be applied on the computes
class const ComputeSchedules({
  /// The list of compute start stop schedules to be applied.
  final pulumi.Input<List<ComputeStartStopSchedule>?>? computeStartStop,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeStartStop':
          ?pulumi.Input.mapOptionalInputValue<
            List<ComputeStartStopSchedule>,
            List<Map<String, dynamic>>
          >(
            computeStartStop,
            (value) =>
                pulumi.Input.encodeList<
                  ComputeStartStopSchedule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeStartStop: pulumi.decodeOptionalInput(
        map['computeStartStop'],
        (value) =>
            pulumi.decodeObjectList(value, ComputeStartStopSchedule.fromMap),
      ),
    );
  }
}
