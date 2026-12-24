// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration.dart';

/// Configuration for gracefully shutting down the instance.
class const SchedulingGracefulShutdown({
  /// Opts-in for graceful shutdown.
  final pulumi.Input<bool?>? enabled,

  /// Specifies time needed to gracefully shut down the instance. After that time, the instance goes to STOPPING even if graceful shutdown is not completed.
  final pulumi.Input<Duration?>? maxDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'maxDuration':
          ?pulumi.Input.mapOptionalInputValue<Duration, Map<String, dynamic>>(
            maxDuration,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      maxDuration: pulumi.decodeOptionalObjectInput(
        map['maxDuration'],
        Duration.fromMap,
      ),
    );
  }
}
