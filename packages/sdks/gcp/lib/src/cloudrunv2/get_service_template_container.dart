// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_service_template_container_build_info.dart';
import 'get_service_template_container_env.dart';
import 'get_service_template_container_liveness_probe.dart';
import 'get_service_template_container_port.dart';
import 'get_service_template_container_readiness_probe.dart';
import 'get_service_template_container_resource.dart';
import 'get_service_template_container_source_code.dart';
import 'get_service_template_container_startup_probe.dart';
import 'get_service_template_container_volume_mount.dart';

class const GetServiceTemplateContainer({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided. Variable references are not supported in Cloud Run.
  required final pulumi.Input<List<String>> args,

  /// Base image for this container. If set, it indicates that the service is enrolled into automatic base image update.
  required final pulumi.Input<String> baseImageUri,

  /// The build info of the container image.
  required final pulumi.Input<List<GetServiceTemplateContainerBuildInfo>>
  buildInfos,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided. Variable references $(VAR_NAME) are expanded using the container's environment. If a variable cannot be resolved, the reference in the input string will be unchanged. The $(VAR_NAME) syntax can be escaped with a double $$, ie: $$(VAR_NAME). Escaped references will never be expanded, regardless of whether the variable exists or not. More info: https://kubernetes.io/docs/tasks/inject-data-application/define-command-argument-container/#running-a-command-in-a-shell
  required final pulumi.Input<List<String>> commands,

  /// Containers which should be started before this container. If specified the container will wait to start until all containers with the listed names are healthy.
  required final pulumi.Input<List<String>> dependsOns,

  /// List of environment variables to set in the container.
  required final pulumi.Input<List<GetServiceTemplateContainerEnv>> envs,

  /// URL of the Container image in Google Container Registry or Google Artifact Registry. More info: https://kubernetes.io/docs/concepts/containers/images
  required final pulumi.Input<String> image,

  /// Periodic probe of container liveness. Container will be restarted if the probe fails. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  required final pulumi.Input<List<GetServiceTemplateContainerLivenessProbe>>
  livenessProbes,

  /// The name of the Cloud Run v2 Service.
  required final pulumi.Input<String> name,

  /// List of ports to expose from the container. Only a single port can be specified. The specified ports must be listening on all interfaces (0.0.0.0) within the container to be accessible.
  ///
  /// If omitted, a port number will be chosen and passed to the container through the PORT environment variable for the container to listen on
  required final pulumi.Input<List<GetServiceTemplateContainerPort>> ports,

  /// Periodic probe of container readiness.
  required final pulumi.Input<List<GetServiceTemplateContainerReadinessProbe>>
  readinessProbes,

  /// Compute Resource requirements by this container. More info: https://kubernetes.io/docs/concepts/storage/persistent-volumes#resources
  required final pulumi.Input<List<GetServiceTemplateContainerResource>>
  resources,

  /// Indicates that this container can act as a sandbox supervisor and launch sandboxes.
  required final pulumi.Input<bool> sandboxLauncher,

  /// Location of the source.
  required final pulumi.Input<List<GetServiceTemplateContainerSourceCode>>
  sourceCodes,

  /// Startup probe of application within the container. All other probes are disabled if a startup probe is provided, until it succeeds. Container will not be added to service endpoints if the probe fails. More info: https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle#container-probes
  required final pulumi.Input<List<GetServiceTemplateContainerStartupProbe>>
  startupProbes,

  /// Volume to mount into the container's filesystem.
  required final pulumi.Input<List<GetServiceTemplateContainerVolumeMount>>
  volumeMounts,

  /// Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image.
  required final pulumi.Input<String> workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'baseImageUri': baseImageUri,
      'buildInfos':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerBuildInfo>,
            List<Map<String, dynamic>>
          >(
            buildInfos,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerBuildInfo,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'commands': commands,
      'dependsOns': dependsOns,
      'envs':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'livenessProbes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerLivenessProbe>,
            List<Map<String, dynamic>>
          >(
            livenessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerLivenessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': name,
      'ports':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'readinessProbes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerReadinessProbe>,
            List<Map<String, dynamic>>
          >(
            readinessProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerReadinessProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerResource>,
            List<Map<String, dynamic>>
          >(
            resources,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'sandboxLauncher': sandboxLauncher,
      'sourceCodes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerSourceCode>,
            List<Map<String, dynamic>>
          >(
            sourceCodes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerSourceCode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startupProbes':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerStartupProbe>,
            List<Map<String, dynamic>>
          >(
            startupProbes,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerStartupProbe,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GetServiceTemplateContainerVolumeMount>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GetServiceTemplateContainerVolumeMount,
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
      baseImageUri: pulumi.decodeInput(
        map['baseImageUri'],
        pulumi.decodeString,
      ),
      buildInfos: pulumi.decodeInput(
        map['buildInfos'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerBuildInfo.fromMap,
        ),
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
          GetServiceTemplateContainerEnv.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbes: pulumi.decodeInput(
        map['livenessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerLivenessProbe.fromMap,
        ),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerPort.fromMap,
        ),
      ),
      readinessProbes: pulumi.decodeInput(
        map['readinessProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerReadinessProbe.fromMap,
        ),
      ),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerResource.fromMap,
        ),
      ),
      sandboxLauncher: pulumi.decodeInput(
        map['sandboxLauncher'],
        pulumi.decodeBool,
      ),
      sourceCodes: pulumi.decodeInput(
        map['sourceCodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerSourceCode.fromMap,
        ),
      ),
      startupProbes: pulumi.decodeInput(
        map['startupProbes'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerStartupProbe.fromMap,
        ),
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServiceTemplateContainerVolumeMount.fromMap,
        ),
      ),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
