// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_region_instance_template_scheduling_graceful_shutdown_max_duration.dart';

class const GetRegionInstanceTemplateSchedulingGracefulShutdown({
  /// Opts-in for graceful shutdown.
  required final pulumi.Input<bool> enabled,

  /// The time allotted for the instance to gracefully shut down.
  /// If the graceful shutdown isn't complete after this time, then the instance
  /// transitions to the STOPPING state.
  required final pulumi.Input<
    List<GetRegionInstanceTemplateSchedulingGracefulShutdownMaxDuration>
  >
  maxDurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'maxDurations':
          pulumi.Input.mapInputValue<
            List<
              GetRegionInstanceTemplateSchedulingGracefulShutdownMaxDuration
            >,
            List<Map<String, dynamic>>
          >(
            maxDurations,
            (value) =>
                pulumi.Input.encodeList<
                  GetRegionInstanceTemplateSchedulingGracefulShutdownMaxDuration,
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
          GetRegionInstanceTemplateSchedulingGracefulShutdownMaxDuration
              .fromMap,
        ),
      ),
    );
  }
}
