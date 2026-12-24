// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_spec_container_env.dart';
import 'get_service_template_spec_container_env_from.dart';
import 'get_service_template_spec_container_liveness_probe.dart';
import 'get_service_template_spec_container_port.dart';
import 'get_service_template_spec_container_readiness_probe.dart';
import 'get_service_template_spec_container_resource.dart';
import 'get_service_template_spec_container_startup_probe.dart';
import 'get_service_template_spec_container_volume_mount.dart';

class const GetServiceTemplateSpecContainer({
  /// Arguments to the entrypoint.
  /// The docker image's CMD is used if this is not provided.
  required final pulumi.Input<List<String>> args,

  /// Entrypoint array. Not executed within a shell.
  /// The docker image's ENTRYPOINT is used if this is not provided.
  required final pulumi.Input<List<String>> commands,

  /// List of sources to populate environment variables in the container.
  /// All invalid keys will be reported as an event when the container is starting.
  /// When a key exists in multiple sources, the value associated with the last source will
  /// take precedence. Values defined by an Env with a duplicate key will take
  /// precedence.
  required final pulumi.Input<List<GetServiceTemplateSpecContainerEnvFrom>>
  envFroms,

  /// List of environment variables to set in the container.
  required final pulumi.Input<List<GetServiceTemplateSpecContainerEnv>> envs,

  /// Docker image name. This is most often a reference to a container located
  /// in the container registry, such as gcr.io/cloudrun/hello
  required final pulumi.Input<String> image,

  /// Periodic probe of container liveness. Container will be restarted if the probe fails.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerLivenessProbe>
  >
  livenessProbes,

  /// Name must be unique within a Google Cloud project and region.
  /// Is required when creating resources. Name is primarily intended
  /// for creation idempotence and configuration definition. Cannot be updated.
  /// More info: https://kubernetes.io/docs/concepts/overview/working-with-objects/names/#names
  required final pulumi.Input<String> name,

  /// List of open ports in the container.
  required final pulumi.Input<List<GetServiceTemplateSpecContainerPort>> ports,

  /// Periodic probe of container readiness.
  required final pulumi.Input<
    List<GetServiceTemplateSpecContainerReadinessProbe>
  >
  readinessProbes,

  /// Compute Resources required by this container. Used to set values such as max memory
  required final pulumi.Input<List<GetServiceTemplateSpecContainerResource>>
  resources,

  /// Indicates that this container can act as a sandbox supervisor and launch sandboxes.
  required final pulumi.Input<bool> sandboxLauncher,

  /// Startup probe of application within the container.
  /// All other probes are disabled if a startup probe is provided, until it
  /// succeeds. Container will not be added to service endpoints if the probe fails.
  required final pulumi.Input<List<GetServiceTemplateSpecContainerStartupProbe>>
  startupProbes,

  /// Volume to mount into the container's filesystem.
  /// Only supports SecretVolumeSources.
  required final pulumi.Input<List<GetServiceTemplateSpecContainerVolumeMount>>
  volumeMounts,

  /// Container's working directory.
  /// If not specified, the container runtime's default will be used, which
  /// might be configured in the container image.
  required final pulumi.Input<String> workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'commands': commands,
      'envFroms':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerEnvFrom>,
            List<Map<String, dynamic>>
          >(
            envFroms,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnvFrom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'livenessProbes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerLivenessProbe>,
            List<Map<String, dynamic>>
          >(
            livenessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerLivenessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'ports':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readinessProbes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerReadinessProbe>,
            List<Map<String, dynamic>>
          >(
            readinessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerReadinessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandboxLauncher': sandboxLauncher,
      'startupProbes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerStartupProbe>,
            List<Map<String, dynamic>>
          >(
            startupProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerStartupProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateSpecContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateSpecContainerVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workingDir': workingDir,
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
      envFroms: pulumi.decodeInput(
        map['envFroms'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnvFrom.fromMap,
        ),
      ),
      envs: pulumi.decodeInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbes: pulumi.decodeInput(
        map['livenessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerLivenessProbe.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerPort.fromMap,
        ),
      ),
      readinessProbes: pulumi.decodeInput(
        map['readinessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerReadinessProbe.fromMap,
        ),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerResource.fromMap,
        ),
      ),
      sandboxLauncher: pulumi.decodeInput(
        map['sandboxLauncher'],
        pulumi.decodeBool,
      ),
      startupProbes: pulumi.decodeInput(
        map['startupProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerStartupProbe.fromMap,
        ),
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateSpecContainerVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
