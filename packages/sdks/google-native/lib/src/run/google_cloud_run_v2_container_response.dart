// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_run_v2_container_port_response.dart';
import 'google_cloud_run_v2_env_var_response.dart';
import 'google_cloud_run_v2_probe_response.dart';
import 'google_cloud_run_v2_resource_requirements_response.dart';
import 'google_cloud_run_v2_volume_mount_response.dart';

/// A single application container. This specifies both the container to run, the command to run in the container and the arguments to supply to it. Note that additional arguments can be supplied by the system to the container at runtime.
class const GoogleCloudRunV2ContainerResponse({
  /// Arguments to the entrypoint. The docker image's CMD is used if this is not provided.
  required final pulumi.Input<List<String>> args,

  /// Entrypoint array. Not executed within a shell. The docker image's ENTRYPOINT is used if this is not provided.
  required final pulumi.Input<List<String>> command,

  /// Names of the containers that must start before this container.
  required final pulumi.Input<List<String>> dependsOn,

  /// List of environment variables to set in the container.
  required final pulumi.Input<List<GoogleCloudRunV2EnvVarResponse>> env,

  /// Name of the container image in Dockerhub, Google Artifact Registry, or Google Container Registry. If the host is not provided, Dockerhub is assumed.
  required final pulumi.Input<String> image,

  /// Periodic probe of container liveness. Container will be restarted if the probe fails.
  required final pulumi.Input<GoogleCloudRunV2ProbeResponse> livenessProbe,

  /// Name of the container specified as a DNS_LABEL (RFC 1123).
  required final pulumi.Input<String> name,

  /// List of ports to expose from the container. Only a single port can be specified. The specified ports must be listening on all interfaces (0.0.0.0) within the container to be accessible. If omitted, a port number will be chosen and passed to the container through the PORT environment variable for the container to listen on.
  required final pulumi.Input<List<GoogleCloudRunV2ContainerPortResponse>>
  ports,

  /// Compute Resource requirements by this container.
  required final pulumi.Input<GoogleCloudRunV2ResourceRequirementsResponse>
  resources,

  /// Startup probe of application within the container. All other probes are disabled if a startup probe is provided, until it succeeds. Container will not be added to service endpoints if the probe fails.
  required final pulumi.Input<GoogleCloudRunV2ProbeResponse> startupProbe,

  /// Volume to mount into the container's filesystem.
  required final pulumi.Input<List<GoogleCloudRunV2VolumeMountResponse>>
  volumeMounts,

  /// Container's working directory. If not specified, the container runtime's default will be used, which might be configured in the container image.
  required final pulumi.Input<String> workingDir,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': args,
      'command': command,
      'dependsOn': dependsOn,
      'env':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV2EnvVarResponse>,
            List<Map<String, dynamic>>
          >(
            env,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2EnvVarResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image': image,
      'livenessProbe':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2ProbeResponse,
            Map<String, dynamic>
          >(livenessProbe, (value) => value.toMap()),
      'name': name,
      'ports':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV2ContainerPortResponse>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2ContainerPortResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resources':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2ResourceRequirementsResponse,
            Map<String, dynamic>
          >(resources, (value) => value.toMap()),
      'startupProbe':
          pulumi.Input.mapInputValue<
            GoogleCloudRunV2ProbeResponse,
            Map<String, dynamic>
          >(startupProbe, (value) => value.toMap()),
      'volumeMounts':
          pulumi.Input.mapInputValue<
            List<GoogleCloudRunV2VolumeMountResponse>,
            List<Map<String, dynamic>>
          >(
            volumeMounts,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudRunV2VolumeMountResponse,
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
      command: pulumi.decodeInput(
        map['command'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dependsOn: pulumi.decodeInput(
        map['dependsOn'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      env: pulumi.decodeInput(
        map['env'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2EnvVarResponse.fromMap,
        ),
      ),
      image: pulumi.decodeInput(map['image'], pulumi.decodeString),
      livenessProbe: pulumi.decodeObjectInput(
        map['livenessProbe'],
        GoogleCloudRunV2ProbeResponse.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      ports: pulumi.decodeInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2ContainerPortResponse.fromMap,
        ),
      ),
      resources: pulumi.decodeObjectInput(
        map['resources'],
        GoogleCloudRunV2ResourceRequirementsResponse.fromMap,
      ),
      startupProbe: pulumi.decodeObjectInput(
        map['startupProbe'],
        GoogleCloudRunV2ProbeResponse.fromMap,
      ),
      volumeMounts: pulumi.decodeInput(
        map['volumeMounts'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudRunV2VolumeMountResponse.fromMap,
        ),
      ),
      workingDir: pulumi.decodeInput(map['workingDir'], pulumi.decodeString),
    );
  }
}
