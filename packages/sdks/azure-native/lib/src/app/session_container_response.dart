// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_var_response.dart';
import 'session_container_resources_response.dart';
import 'session_probe_response.dart';

/// Container definitions for the sessions of the session pool.
class const SessionContainerResponse({
  /// Container start command arguments.
  final pulumi.Input<List<String>?>? args,

  /// Container start command.
  final pulumi.Input<List<String>?>? command,

  /// Container environment variables.
  final pulumi.Input<List<EnvironmentVarResponse>?>? env,

  /// Container image tag.
  final pulumi.Input<String?>? image,

  /// Custom container name.
  final pulumi.Input<String?>? name,

  /// List of probes for the container.
  final pulumi.Input<List<SessionProbeResponse>?>? probes,

  /// Container resource requirements.
  final pulumi.Input<SessionContainerResourcesResponse?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'command': ?command,
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVarResponse>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVarResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': ?image,
      'name': ?name,
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SessionProbeResponse>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) =>
                pulumi.Input.encodeList<
                  SessionProbeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            SessionContainerResourcesResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      command: pulumi.decodeOptionalInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeOptionalInput(
        map['env'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVarResponse.fromMap),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, SessionProbeResponse.fromMap),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        SessionContainerResourcesResponse.fromMap,
      ),
    );
  }
}
