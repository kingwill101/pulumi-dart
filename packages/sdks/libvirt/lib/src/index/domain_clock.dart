// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_clock_timer.dart';

class const DomainClock({
  /// Sets the amount by which the guest's clock is adjusted during timekeeping.
  final pulumi.Input<String?>? adjustment,

  /// Specifies the basis for the clock adjustments, usually defining a time reference.
  final pulumi.Input<String?>? basis,

  /// Configures an offset to the guest's clock time, allowing for time synchronization.
  final pulumi.Input<String?>? offset,

  /// Determines when the clock starts, affecting how time is counted in the guest.
  final pulumi.Input<double?>? start,

  /// Sets the time zone for the guest clock, influencing the display of local time.
  final pulumi.Input<String?>? timeZone,

  /// Configures timer settings that manage clock updates and adjustments.
  final pulumi.Input<List<DomainClockTimer>?>? timers,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adjustment': ?adjustment,
      'basis': ?basis,
      'offset': ?offset,
      'start': ?start,
      'timeZone': ?timeZone,
      'timers':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainClockTimer>,
            List<Map<String, dynamic>>
          >(
            timers,
            (value) =>
                pulumi.Input.encodeList<DomainClockTimer, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adjustment: pulumi.decodeOptionalInput(
        map['adjustment'],
        pulumi.decodeString,
      ),
      basis: pulumi.decodeOptionalInput(map['basis'], pulumi.decodeString),
      offset: pulumi.decodeOptionalInput(map['offset'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeNumber),
      timeZone: pulumi.decodeOptionalInput(
        map['timeZone'],
        pulumi.decodeString,
      ),
      timers: pulumi.decodeOptionalInput(
        map['timers'],
        (value) => pulumi.decodeObjectList(value, DomainClockTimer.fromMap),
      ),
    );
  }
}
