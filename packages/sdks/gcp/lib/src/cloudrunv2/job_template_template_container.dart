// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_template_template_container_env.dart';
import 'job_template_template_container_port.dart';
import 'job_template_template_container_resources.dart';
import 'job_template_template_container_startup_probe.dart';
import 'job_template_template_container_volume_mount.dart';

class const JobTemplateTemplateContainer({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided. Variable references are not supported in Cloud Run.
  final pulumi.Input<List<String>?>? args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. The $(VAR_NAME) syntax can be escaped with a double $$, ie: $$(VAR_NAME). Escaped references will never be expanded, regardless of whether the variable exists or not. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
  final pulumi.Input<List<String>?>? commands,

  /// Names of the containers that must start before this container.
  final pulumi.Input<List<String>?>? dependsOns,

  /// List of environment variables to set in the container.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateContainerEnv>?>? envs,

  /// URL of the Container image in Google Container Registry or Google Artifact Registry. More info: https://kubernetes.io/docs/concepts/containers/images
  required final pulumi.Input<String> image,

  /// Name of the container specified as a DNS_LABEL.
  final pulumi.Input<String?>? name,

  /// List of ports to expose from the container. Only a single port can be specified. The specified ports must be listening on all interfaces (0.0.0.0) within the container to be accessible.
  /// If omitted, a port number will be chosen and passed to the container through the PORT environment variable for the container to listen on
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateContainerPort>?>? ports,

  /// Compute Resource requirements by this container. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#resources
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateContainerResources?>? resources,

  /// Indicates that this container can act as a sandbox supervisor and launch sandboxes.
  final pulumi.Input<bool?>? sandboxLauncher,

  /// Startup probe of application within the container.
  /// All other probes are disabled if a startup probe is provided, until it
  /// succeeds. Container will not be added to service endpoints if the probe fails.
  /// Structure is documented below.
  final pulumi.Input<JobTemplateTemplateContainerStartupProbe?>? startupProbe,

  /// Volume to mount into the container's filesystem.
  /// Structure is documented below.
  final pulumi.Input<List<JobTemplateTemplateContainerVolumeMount>?>?
  volumeMounts,

  /// Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image.
  final pulumi.Input<String?>? workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'dependsOns': ?dependsOns,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'name': ?name,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateContainerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateContainerResources,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'sandboxLauncher': ?sandboxLauncher,
      'startupProbe':
          ?pulumi.Input.mapOptionalInputValue<
            JobTemplateTemplateContainerStartupProbe,
            Map<String, dynamic>
          >(startupProbe, (value) => value.toMap()),
      'volumeMounts':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobTemplateTemplateContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  JobTemplateTemplateContainerVolumeMount,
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
      dependsOns: pulumi.decodeOptionalInput(
        map['dependsOns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateContainerPort.fromMap,
        ),
      ),
      resources: pulumi.decodeOptionalObjectInput(
        map['resources'],
        JobTemplateTemplateContainerResources.fromMap,
      ),
      sandboxLauncher: pulumi.decodeOptionalInput(
        map['sandboxLauncher'],
        pulumi.decodeBool,
      ),
      startupProbe: pulumi.decodeOptionalObjectInput(
        map['startupProbe'],
        JobTemplateTemplateContainerStartupProbe.fromMap,
      ),
      volumeMounts: pulumi.decodeOptionalInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          JobTemplateTemplateContainerVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeOptionalInput(
        map['workingDir'],
        pulumi.decodeString,
      ),
    );
  }
}
