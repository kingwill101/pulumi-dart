// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'environment_var.dart';
import 'session_container_resources.dart';
import 'session_probe.dart';

/// Container definitions for the sessions of the session pool.
class const SessionContainer({
  /// Container start command arguments.
  final pulumi.Input<List<String>?>? args,

  /// Container start command.
  final pulumi.Input<List<String>?>? command,

  /// Container environment variables.
  final pulumi.Input<List<EnvironmentVar>?>? env,

  /// Container image tag.
  final pulumi.Input<String?>? image,

  /// Custom container name.
  final pulumi.Input<String?>? name,

  /// List of probes for the container.
  final pulumi.Input<List<SessionProbe>?>? probes,

  /// Container resource requirements.
  final pulumi.Input<SessionContainerResources?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'command': ?command,
      'env':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVar>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<EnvironmentVar, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'image': ?image,
      'name': ?name,
      'probes':
          ?pulumi.Input.mapOptionalInputValue<
            List<SessionProbe>,
            List<Map<String, dynamic>>
          >(
            probes,
            (value) =>
                pulumi.Input.encodeList<SessionProbe, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            SessionContainerResources,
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
        (value) => pulumi.decodeObjectList(value, EnvironmentVar.fromMap),
      ),
      image: pulumi.decodeOptionalInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      probes: pulumi.decodeOptionalInput(
        map['probes'],
        (value) => pulumi.decodeObjectList(value, SessionProbe.fromMap),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        SessionContainerResources.fromMap,
      ),
    );
  }
}
