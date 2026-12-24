// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_scheduling_graceful_shutdown_max_duration.dart';

class const GetInstanceSchedulingGracefulShutdown({
  /// Opts-in for graceful shutdown.
  required final pulumi.Input<bool> enabled,

  /// The time allotted for the instance to gracefully shut down.
  /// If the graceful shutdown isn't complete after this time, then the instance
  /// transitions to the STOPPING state.
  required final pulumi.Input<
    List<GetInstanceSchedulingGracefulShutdownMaxDuration>
  >
  maxDurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'maxDurations':
          pulumi.Input.mapInputValue<
            List<GetInstanceSchedulingGracefulShutdownMaxDuration>,
            List<Map<String, dynamic>>
          >(
            maxDurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceSchedulingGracefulShutdownMaxDuration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      maxDurations: pulumi.decodeInput(
        map['maxDurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceSchedulingGracefulShutdownMaxDuration.fromMap,
        ),
      ),
    );
  }
}
