// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_transfer_config_schedule_options_v2_event_driven_schedule.dart';

class const DataTransferConfigScheduleOptionsV2({
  /// Event-driven transfer schedule options. If set, the transfer will be
  /// scheduled upon events arriving.
  required final pulumi.Input<
    DataTransferConfigScheduleOptionsV2EventDrivenSchedule
  >
  eventDrivenSchedule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eventDrivenSchedule':
          pulumi.Input.mapInputValue<
            DataTransferConfigScheduleOptionsV2EventDrivenSchedule,
            Map<String, dynamic>
          >(eventDrivenSchedule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eventDrivenSchedule: pulumi.decodeObjectInput(
        map['eventDrivenSchedule'],
        DataTransferConfigScheduleOptionsV2EventDrivenSchedule.fromMap,
      ),
    );
  }
}
