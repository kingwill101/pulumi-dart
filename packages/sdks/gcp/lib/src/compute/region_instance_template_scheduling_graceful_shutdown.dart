// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'region_instance_template_scheduling_graceful_shutdown_max_duration.dart';

class const RegionInstanceTemplateSchedulingGracefulShutdown({
  /// Opts-in for graceful shutdown.
  required final pulumi.Input<bool> enabled,

  /// The time allotted for the instance to gracefully shut down.
  /// If the graceful shutdown isn't complete after this time, then the instance
  /// transitions to the STOPPING state. Structure is documented below.
  final pulumi.Input<
    RegionInstanceTemplateSchedulingGracefulShutdownMaxDuration?
  >?
  maxDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'maxDuration':
          ?pulumi.Input.mapOptionalInputValue<
            RegionInstanceTemplateSchedulingGracefulShutdownMaxDuration,
            Map<String, dynamic>
          >(maxDuration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      maxDuration: pulumi.decodeOptionalObjectInput(
        map['maxDuration'],
        RegionInstanceTemplateSchedulingGracefulShutdownMaxDuration.fromMap,
      ),
    );
  }
}
