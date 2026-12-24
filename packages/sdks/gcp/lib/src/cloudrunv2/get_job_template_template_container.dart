// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_job_template_template_container_env.dart';
import 'get_job_template_template_container_port.dart';
import 'get_job_template_template_container_resource.dart';
import 'get_job_template_template_container_startup_probe.dart';
import 'get_job_template_template_container_volume_mount.dart';

class const GetJobTemplateTemplateContainer({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided. Variable references are not supported in Cloud Run.
  required final pulumi.Input<List<String>> args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. The $(VAR_NAME) syntax can be escaped with a double $$, ie: $$(VAR_NAME). Escaped references will never be expanded, regardless of whether the variable exists or not. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
  required final pulumi.Input<List<String>> commands,

  /// Names of the containers that must start before this container.
  required final pulumi.Input<List<String>> dependsOns,

  /// List of environment variables to set in the container.
  required final pulumi.Input<List<GetJobTemplateTemplateContainerEnv>> envs,

  /// URL of the Container image in Google Container Registry or Google Artifact Registry. More info: https://kubernetes.io/docs/concepts/containers/images
  required final pulumi.Input<String> image,

  /// The name of the Cloud Run v2 Job.
  required final pulumi.Input<String> name,

  /// List of ports to expose from the container. Only a single port can be specified. The specified ports must be listening on all interfaces (0.0.0.0) within the container to be accessible.
  ///
  /// If omitted, a port number will be chosen and passed to the container through the PORT environment variable for the container to listen on
  required final pulumi.Input<List<GetJobTemplateTemplateContainerPort>> ports,

  /// Compute Resource requirements by this container. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#resources
  required final pulumi.Input<List<GetJobTemplateTemplateContainerResource>>
  resources,

  /// Indicates that this container can act as a sandbox supervisor and launch sandboxes.
  required final pulumi.Input<bool> sandboxLauncher,

  /// Startup probe of application within the container.
  /// All other probes are disabled if a startup probe is provided, until it
  /// succeeds. Container will not be added to service endpoints if the probe fails.
  required final pulumi.Input<List<GetJobTemplateTemplateContainerStartupProbe>>
  startupProbes,

  /// Volume to mount into the container's filesystem.
  required final pulumi.Input<List<GetJobTemplateTemplateContainerVolumeMount>>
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
            List<GetJobTemplateTemplateContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'name': name,
      'ports':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateContainerResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainerResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandboxLauncher': sandboxLauncher,
      'startupProbes':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateContainerStartupProbe>,
            List<Map<String, dynamic>>
          >(
            startupProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainerStartupProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetJobTemplateTemplateContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetJobTemplateTemplateContainerVolumeMount,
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
          GetJobTemplateTemplateContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateContainerPort.fromMap,
        ),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateContainerResource.fromMap,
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
          GetJobTemplateTemplateContainerStartupProbe.fromMap,
        ),
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetJobTemplateTemplateContainerVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
