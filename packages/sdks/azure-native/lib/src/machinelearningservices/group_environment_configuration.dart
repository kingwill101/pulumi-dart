// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'probe_settings.dart';
import 'string_string_key_value_pair.dart';

/// Environment configuration options.
class const GroupEnvironmentConfiguration({
  /// ARM resource ID of the environment specification for the inference pool.
  final pulumi.Input<String?>? environmentId,

  /// Environment variables configuration for the inference pool.
  final pulumi.Input<List<StringStringKeyValuePair>?>? environmentVariables,

  /// Liveness probe monitors the health of the container regularly.
  final pulumi.Input<ProbeSettings?>? livenessProbe,

  /// Readiness probe validates if the container is ready to serve traffic. The properties and defaults are the same as liveness probe.
  final pulumi.Input<ProbeSettings?>? readinessProbe,

  /// This verifies whether the application within a container is started. Startup probes run before any other probe, and, unless it finishes successfully, disables other probes.
  final pulumi.Input<ProbeSettings?>? startupProbe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'environmentId': ?environmentId,
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<StringStringKeyValuePair>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  StringStringKeyValuePair,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'livenessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettings,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettings,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'startupProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ProbeSettings,
            Map<String, dynamic>
          >(startupProbe, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      environmentId: pulumi.decodeOptionalInput(
        map['environmentId'],
        pulumi.decodeString,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectList(value, StringStringKeyValuePair.fromMap),
      ),
      livenessProbe: pulumi.decodeOptionalObjectInput(
        map['livenessProbe'],
        ProbeSettings.fromMap,
      ),
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        ProbeSettings.fromMap,
      ),
      startupProbe: pulumi.decodeOptionalObjectInput(
        map['startupProbe'],
        ProbeSettings.fromMap,
      ),
    );
  }
}
