// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_template_container_env.dart';
import 'get_app_template_container_liveness_probe.dart';
import 'get_app_template_container_readiness_probe.dart';
import 'get_app_template_container_startup_probe.dart';
import 'get_app_template_container_volume_mount.dart';

class const GetAppTemplateContainer({
  /// A list of extra arguments passed to the container.
  required final pulumi.Input<List<String>> args,

  /// A command passed to the container to override the default. This is provided as a list of command line elements without spaces.
  required final pulumi.Input<List<String>> commands,

  /// The amount of vCPU allocated to the container.
  required final pulumi.Input<double> cpu,

  /// One or more `env` blocks as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainerEnv>> envs,

  /// The amount of ephemeral storage available to the Container App.
  required final pulumi.Input<String> ephemeralStorage,

  /// The image to use to create the container.
  required final pulumi.Input<String> image,

  /// A `livenessProbe` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainerLivenessProbe>>
  livenessProbes,

  /// The amount of memory allocated to the container.
  required final pulumi.Input<String> memory,

  /// The name of the Container App.
  required final pulumi.Input<String> name,

  /// A `readinessProbe` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainerReadinessProbe>>
  readinessProbes,

  /// A `startupProbe` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainerStartupProbe>>
  startupProbes,

  /// A `volumeMounts` block as detailed below.
  required final pulumi.Input<List<GetAppTemplateContainerVolumeMount>>
  volumeMounts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'commands': commands,
      'cpu': cpu,
      'envs':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ephemeralStorage': ephemeralStorage,
      'image': image,
      'livenessProbes':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainerLivenessProbe>,
            List<Map<String, dynamic>>
          >(
            livenessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainerLivenessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'memory': memory,
      'name': name,
      'readinessProbes':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainerReadinessProbe>,
            List<Map<String, dynamic>>
          >(
            readinessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainerReadinessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startupProbes':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainerStartupProbe>,
            List<Map<String, dynamic>>
          >(
            startupProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainerStartupProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetAppTemplateContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetAppTemplateContainerVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeNumber),
      envs: pulumi.decodeInput(
        map['envs'],
        (value) =>
            pulumi.decodeObjectList(value, GetAppTemplateContainerEnv.fromMap),
      ),
      ephemeralStorage: pulumi.decodeInput(
        map['ephemeralStorage'],
        pulumi.decodeString,
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbes: pulumi.decodeInput(
        map['livenessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateContainerLivenessProbe.fromMap,
        ),
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      readinessProbes: pulumi.decodeInput(
        map['readinessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateContainerReadinessProbe.fromMap,
        ),
      ),
      startupProbes: pulumi.decodeInput(
        map['startupProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateContainerStartupProbe.fromMap,
        ),
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAppTemplateContainerVolumeMount.fromMap,
        ),
      ),
    );
  }
}
