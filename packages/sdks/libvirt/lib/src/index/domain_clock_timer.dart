// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_clock_timer_catch_up.dart';

class const DomainClockTimer({
  /// Sets parameters for catching up time when the guest clock falls behind.
  final pulumi.Input<DomainClockTimerCatchUp?>? catchUp,

  /// Configures the frequency of timer interrupts for managing clock updates.
  final pulumi.Input<double?>? frequency,

  /// Specifies the operational mode of the timer, affecting how it functions in the domain.
  final pulumi.Input<String?>? mode,

  /// Sets a name for the timer used in the domain, which can be for identification purposes.
  required final pulumi.Input<String> name,

  /// Indicates the presence of a timer in the domain configuration.
  final pulumi.Input<String?>? present,

  /// Configures the tick policy for the timer, influencing how timekeeping events are managed.
  final pulumi.Input<String?>? tickPolicy,

  /// Specifies whether to track the timer's state, affecting timed operations.
  final pulumi.Input<String?>? track,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'catchUp':
          ?pulumi.Input.mapOptionalInputValue<
            DomainClockTimerCatchUp,
            Map<String, dynamic>
          >(catchUp, (value) => value.toMap()),
      'frequency': ?frequency,
      'mode': ?mode,
      'name': name,
      'present': ?present,
      'tickPolicy': ?tickPolicy,
      'track': ?track,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      catchUp: pulumi.decodeOptionalObjectInput(
        map['catchUp'],
        DomainClockTimerCatchUp.fromMap,
      ),
      frequency: pulumi.decodeOptionalInput(
        map['frequency'],
        pulumi.decodeNumber,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      present: pulumi.decodeOptionalInput(map['present'], pulumi.decodeString),
      tickPolicy: pulumi.decodeOptionalInput(
        map['tickPolicy'],
        pulumi.decodeString,
      ),
      track: pulumi.decodeOptionalInput(map['track'], pulumi.decodeString),
    );
  }
}
