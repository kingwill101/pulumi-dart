// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'refresh_schedule_schedule_schedule_frequency_refresh_on_day.dart';

class const RefreshScheduleScheduleScheduleFrequency({
  /// Interval between scheduled refreshes. Valid values are `MINUTE15`, `MINUTE30`, `HOURLY`, `DAILY`, `WEEKLY` and `MONTHLY`.
  required final pulumi.Input<String> interval,

  /// [Refresh on entity](https://docs.aws.amazon.com/quicksight/latest/APIReference/API_ScheduleRefreshOnEntity.html) configuration for weekly or monthly schedules. See `refreshOnDay` Block.
  final pulumi.Input<RefreshScheduleScheduleScheduleFrequencyRefreshOnDay?>?
  refreshOnDay,

  /// Time of day that you want the dataset to refresh. This value is expressed in `HH:MM` format. This field is not required for schedules that refresh hourly.
  final pulumi.Input<String?>? timeOfTheDay,

  /// Timezone that you want the refresh schedule to use.
  final pulumi.Input<String?>? timezone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'interval': interval,
      'refreshOnDay':
          ?pulumi.Input.mapOptionalInputValue<
            RefreshScheduleScheduleScheduleFrequencyRefreshOnDay,
            Map<String, dynamic>
          >(refreshOnDay, (value) => value.toMap()),
      'timeOfTheDay': ?timeOfTheDay,
      'timezone': ?timezone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      interval: pulumi.decodeInput(map['interval'], pulumi.decodeString),
      refreshOnDay: pulumi.decodeOptionalObjectInput(
        map['refreshOnDay'],
        RefreshScheduleScheduleScheduleFrequencyRefreshOnDay.fromMap,
      ),
      timeOfTheDay: pulumi.decodeOptionalInput(
        map['timeOfTheDay'],
        pulumi.decodeString,
      ),
      timezone: pulumi.decodeOptionalInput(
        map['timezone'],
        pulumi.decodeString,
      ),
    );
  }
}
