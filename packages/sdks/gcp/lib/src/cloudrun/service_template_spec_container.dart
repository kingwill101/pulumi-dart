// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_template_spec_container_env.dart';
import 'service_template_spec_container_env_from.dart';
import 'service_template_spec_container_liveness_probe.dart';
import 'service_template_spec_container_port.dart';
import 'service_template_spec_container_readiness_probe.dart';
import 'service_template_spec_container_resources.dart';
import 'service_template_spec_container_startup_probe.dart';
import 'service_template_spec_container_volume_mount.dart';

class const ServiceTemplateSpecContainer({
  /// Arguments to the entrypoint.
  /// The docker image's CMD is used if this is not provided.
  final pulumi.Input<List<String>?>? args,

  /// Entrypoint array. Not executed within a shell.
  /// The docker image's ENTRYPOINT is used if this is not provided.
  final pulumi.Input<List<String>?>? commands,

  /// (Optional, Deprecated)
  /// List of sources to populate environment variables in the container.
  /// All invalid keys will be reported as an event when the container is starting.
  /// When a key exists in multiple sources, the value associated with the last source will
  /// take precedence. Values defined by an Env with a duplicate key will take
  /// precedence.
  /// Structure is documented below.
  ///
  /// &gt; **Warning:** `envFrom` is deprecated and will be removed in a future major release. This field is not supported by the Cloud Run API.
  final pulumi.Input<List<ServiceTemplateSpecContainerEnvFrom>?>? envFroms,

  /// List of environment variables to set in the container.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTemplateSpecContainerEnv>?>? envs,

  /// Docker image name. This is most often a reference to a container located
  /// in the container registry, such as gcr.io/cloudrun/hello
  required final pulumi.Input<String> image,

  /// Periodic probe of container liveness. Container will be restarted if the probe fails. More info:
  /// https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerLivenessProbe?>? livenessProbe,

  /// Name of the container
  final pulumi.Input<String?>? name,

  /// List of open ports in the container.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTemplateSpecContainerPort>?>? ports,

  /// Periodic probe of container readiness.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerReadinessProbe?>?
  readinessProbe,

  /// Compute Resources required by this container. Used to set values such as max memory
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerResources?>? resources,

  /// Indicates that this container can act as a sandbox supervisor and launch sandboxes.
  final pulumi.Input<bool?>? sandboxLauncher,

  /// Startup probe of application within the container.
  /// All other probes are disabled if a startup probe is provided, until it
  /// succeeds. Container will not be added to service endpoints if the probe fails.
  /// Structure is documented below.
  final pulumi.Input<ServiceTemplateSpecContainerStartupProbe?>? startupProbe,

  /// Volume to mount into the container's filesystem.
  /// Only supports SecretVolumeSources.
  /// Structure is documented below.
  final pulumi.Input<List<ServiceTemplateSpecContainerVolumeMount>?>?
  volumeMounts,

  /// (Optional, Deprecated)
  /// Container's working directory.
  /// If not specified, the container runtime's default will be used, which
  /// might be configured in the container image.
  ///
  /// &gt; **Warning:** `workingDir` is deprecated and will be removed in a future major release. This field is not supported by the Cloud Run API.
  final pulumi.Input<String?>? workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'envFroms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTemplateSpecContainerEnvFrom>,
            List<Map<String, dynamic>>
          >(
            envFroms,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTemplateSpecContainerEnvFrom,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTemplateSpecContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTemplateSpecContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'livenessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerLivenessProbe,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'name': ?name,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTemplateSpecContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTemplateSpecContainerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readinessProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerReadinessProbe,
            Map<String, dynamic>
          >(readinessProbe, (value) => value.toMap()),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerResources,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'sandboxLauncher': ?sandboxLauncher,
      'startupProbe':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceTemplateSpecContainerStartupProbe,
            Map<String, dynamic>
          >(startupProbe, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceTemplateSpecContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceTemplateSpecContainerVolumeMount,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workingDir': ?workingDir,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      commands: pulumi.decodeOptionalInput(
        map['commands'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envFroms: pulumi.decodeOptionalInput(
        map['envFroms'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTemplateSpecContainerEnvFrom.fromMap,
        ),
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTemplateSpecContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbe: pulumi.decodeOptionalObjectInput(
        map['livenessProbe'],
        ServiceTemplateSpecContainerLivenessProbe.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTemplateSpecContainerPort.fromMap,
        ),
      ),
      readinessProbe: pulumi.decodeOptionalObjectInput(
        map['readinessProbe'],
        ServiceTemplateSpecContainerReadinessProbe.fromMap,
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        ServiceTemplateSpecContainerResources.fromMap,
      ),
      sandboxLauncher: pulumi.decodeOptionalInput(
        map['sandboxLauncher'],
        pulumi.decodeBool,
      ),
      startupProbe: pulumi.decodeOptionalObjectInput(
        map['startupProbe'],
        ServiceTemplateSpecContainerStartupProbe.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceTemplateSpecContainerVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeOptionalInput(
        map['workingDir'],
        pulumi.decodeString,
      ),
    );
  }
}
