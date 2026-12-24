// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'duration_response.dart';

/// Configuration for gracefully shutting down the instance.
class const SchedulingGracefulShutdownResponse({
  /// Opts-in for graceful shutdown.
  required final pulumi.Input<bool> enabled,

  /// Specifies time needed to gracefully shut down the instance. After that time, the instance goes to STOPPING even if graceful shutdown is not completed.
  required final pulumi.Input<DurationResponse> maxDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': enabled,
      'maxDuration':
          pulumi.Input.mapInputValue<DurationResponse, Map<String, dynamic>>(
            maxDuration,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      maxDuration: pulumi.decodeObjectInput(
        map['maxDuration'],
        DurationResponse.fromMap,
      ),
    );
  }
}
