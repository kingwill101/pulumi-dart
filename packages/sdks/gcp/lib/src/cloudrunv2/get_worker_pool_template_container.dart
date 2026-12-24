// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_worker_pool_template_container_env.dart';
import 'get_worker_pool_template_container_liveness_probe.dart';
import 'get_worker_pool_template_container_resource.dart';
import 'get_worker_pool_template_container_startup_probe.dart';
import 'get_worker_pool_template_container_volume_mount.dart';

class const GetWorkerPoolTemplateContainer({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided. Variable references are not supported in Cloud Run.
  required final pulumi.Input<List<String>> args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. The $(VAR_NAME) syntax can be escaped with a double $$, ie: $$(VAR_NAME). Escaped references will never be expanded, regardless of whether the variable exists or not. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
  required final pulumi.Input<List<String>> commands,

  /// Names of the containers that must start before this container.
  required final pulumi.Input<List<String>> dependsOns,

  /// List of environment variables to set in the container.
  required final pulumi.Input<List<GetWorkerPoolTemplateContainerEnv>> envs,

  /// URL of the Container image in Google Container Registry or Google Artifact Registry. More info: https://kubernetes.io/docs/concepts/containers/images
  required final pulumi.Input<String> image,

  /// Periodic probe of container liveness. Container will be restarted if the probe fails.
  required final pulumi.Input<List<GetWorkerPoolTemplateContainerLivenessProbe>>
  livenessProbes,

  /// The name of the Cloud Run v2 Worker Pool.
  required final pulumi.Input<String> name,

  /// Compute Resource requirements by this container. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#resources
  required final pulumi.Input<List<GetWorkerPoolTemplateContainerResource>>
  resources,

  /// Indicates that this container can act as a sandbox supervisor and launch sandboxes.
  required final pulumi.Input<bool> sandboxLauncher,

  /// Startup probe of application within the container. All other probes are disabled if a startup probe is provided, until it succeeds. Container will not be added to service endpoints if the probe fails.
  required final pulumi.Input<List<GetWorkerPoolTemplateContainerStartupProbe>>
  startupProbes,

  /// Volume to mount into the container's filesystem.
  required final pulumi.Input<List<GetWorkerPoolTemplateContainerVolumeMount>>
  volumeMounts,

  /// Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image.
  required final pulumi.Input<String> workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'commands': commands,
      'dependsOns': dependsOns,
      'envs':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'livenessProbes':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerLivenessProbe>,
            List<Map<String, dynamic>>
          >(
            livenessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerLivenessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'resources':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandboxLauncher': sandboxLauncher,
      'startupProbes':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerStartupProbe>,
            List<Map<String, dynamic>>
          >(
            startupProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerStartupProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetWorkerPoolTemplateContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetWorkerPoolTemplateContainerVolumeMount,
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
      dependsOns: pulumi.decodeInput(
        map['dependsOns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envs: pulumi.decodeInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbes: pulumi.decodeInput(
        map['livenessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerLivenessProbe.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerResource.fromMap,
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
          GetWorkerPoolTemplateContainerStartupProbe.fromMap,
        ),
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetWorkerPoolTemplateContainerVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
