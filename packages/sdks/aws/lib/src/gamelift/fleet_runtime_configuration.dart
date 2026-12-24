// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'fleet_runtime_configuration_server_process.dart';

class const FleetRuntimeConfiguration({
  /// Maximum amount of time (in seconds) that a game session can remain in status `ACTIVATING`.
  final pulumi.Input<int?>? gameSessionActivationTimeoutSeconds,

  /// Maximum number of game sessions with status `ACTIVATING` to allow on an instance simultaneously.
  final pulumi.Input<int?>? maxConcurrentGameSessionActivations,

  /// Collection of server process configurations that describe which server processes to run on each instance in a fleet. See below.
  final pulumi.Input<List<FleetRuntimeConfigurationServerProcess>?>?
  serverProcesses,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gameSessionActivationTimeoutSeconds':
          ?gameSessionActivationTimeoutSeconds,
      'maxConcurrentGameSessionActivations':
          ?maxConcurrentGameSessionActivations,
      'serverProcesses':
          ?pulumi.Input.mapOptionalInputValue<
            List<FleetRuntimeConfigurationServerProcess>,
            List<Map<String, dynamic>>
          >(
            serverProcesses,
            (value) =>
                pulumi.Input.encodeList<
                  FleetRuntimeConfigurationServerProcess,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gameSessionActivationTimeoutSeconds: pulumi.decodeOptionalInput(
        map['gameSessionActivationTimeoutSeconds'],
        pulumi.decodeInt,
      ),
      maxConcurrentGameSessionActivations: pulumi.decodeOptionalInput(
        map['maxConcurrentGameSessionActivations'],
        pulumi.decodeInt,
      ),
      serverProcesses: pulumi.decodeOptionalInput(
        map['serverProcesses'],
        (value) => pulumi.decodeObjectList(
          value,
          FleetRuntimeConfigurationServerProcess.fromMap,
        ),
      ),
    );
  }
}
