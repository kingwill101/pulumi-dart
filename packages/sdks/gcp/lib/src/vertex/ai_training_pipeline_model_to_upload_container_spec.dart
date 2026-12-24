// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_training_pipeline_model_to_upload_container_spec_env.dart';
import 'ai_training_pipeline_model_to_upload_container_spec_grpc_port.dart';
import 'ai_training_pipeline_model_to_upload_container_spec_health_probe.dart';
import 'ai_training_pipeline_model_to_upload_container_spec_port.dart';
import 'ai_training_pipeline_model_to_upload_container_spec_startup_probe.dart';

class const AiTrainingPipelineModelToUploadContainerSpec({
  /// Specifies the arguments to the command when the container starts.
  final pulumi.Input<List<String>?>? args,

  /// Specifies the command that runs when the container starts.
  final pulumi.Input<List<String>?>? commands,

  /// Deployment timeout. Limit for deployment timeout is 2 hours.
  final pulumi.Input<String?>? deploymentTimeout,

  /// List of environment variables to be set in the container.
  /// Structure is documented below.
  final pulumi.Input<List<AiTrainingPipelineModelToUploadContainerSpecEnv>?>?
  envs,

  /// List of ports to expose from the container for gRPC.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiTrainingPipelineModelToUploadContainerSpecGrpcPort>?
  >?
  grpcPorts,

  /// Specification for Kubernetes readiness probe.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineModelToUploadContainerSpecHealthProbe?>?
  healthProbe,

  /// HTTP path on the container to send health checks to.
  final pulumi.Input<String?>? healthRoute,

  /// URI of the Docker image to be used as the custom container for serving predictions.
  required final pulumi.Input<String> imageUri,

  /// List of ports that are exposed by the container's process.
  /// Structure is documented below.
  final pulumi.Input<List<AiTrainingPipelineModelToUploadContainerSpecPort>?>?
  ports,

  /// HTTP path on the container to send prediction requests to.
  final pulumi.Input<String?>? predictRoute,

  /// The amount of the VM memory to reserve as the shared memory for the model in megabytes.
  final pulumi.Input<String?>? sharedMemorySizeMb,

  /// Specification for Kubernetes startup probe.
  /// Structure is documented below.
  final pulumi.Input<AiTrainingPipelineModelToUploadContainerSpecStartupProbe?>?
  startupProbe,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'commands': ?commands,
      'deploymentTimeout': ?deploymentTimeout,
      'envs':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiTrainingPipelineModelToUploadContainerSpecEnv>,
            List<Map<String, dynamic>>
          >(
            envs,
            (value) =>
                pulumi.Input.encodeList<
                  AiTrainingPipelineModelToUploadContainerSpecEnv,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'grpcPorts':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiTrainingPipelineModelToUploadContainerSpecGrpcPort>,
            List<Map<String, dynamic>>
          >(
            grpcPorts,
            (value) =>
                pulumi.Input.encodeList<
                  AiTrainingPipelineModelToUploadContainerSpecGrpcPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'healthProbe':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineModelToUploadContainerSpecHealthProbe,
            Map<String, dynamic>
          >(healthProbe, (value) => value.toMap()),
      'healthRoute': ?healthRoute,
      'imageUri': imageUri,
      'ports':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiTrainingPipelineModelToUploadContainerSpecPort>,
            List<Map<String, dynamic>>
          >(
            ports,
            (value) =>
                pulumi.Input.encodeList<
                  AiTrainingPipelineModelToUploadContainerSpecPort,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'predictRoute': ?predictRoute,
      'sharedMemorySizeMb': ?sharedMemorySizeMb,
      'startupProbe':
          ?pulumi.Input.mapOptionalInputValue<
            AiTrainingPipelineModelToUploadContainerSpecStartupProbe,
            Map<String, dynamic>
          >(startupProbe, (value) => value.toMap()),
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
      deploymentTimeout: pulumi.decodeOptionalInput(
        map['deploymentTimeout'],
        pulumi.decodeString,
      ),
      envs: pulumi.decodeOptionalInput(
        map['envs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiTrainingPipelineModelToUploadContainerSpecEnv.fromMap,
        ),
      ),
      grpcPorts: pulumi.decodeOptionalInput(
        map['grpcPorts'],
        (value) => pulumi.decodeObjectList(
          value,
          AiTrainingPipelineModelToUploadContainerSpecGrpcPort.fromMap,
        ),
      ),
      healthProbe: pulumi.decodeOptionalObjectInput(
        map['healthProbe'],
        AiTrainingPipelineModelToUploadContainerSpecHealthProbe.fromMap,
      ),
      healthRoute: pulumi.decodeOptionalInput(
        map['healthRoute'],
        pulumi.decodeString,
      ),
      imageUri: pulumi.decodeInput(map['imageUri'], pulumi.decodeString),
      ports: pulumi.decodeOptionalInput(
        map['ports'],
        (value) => pulumi.decodeObjectList(
          value,
          AiTrainingPipelineModelToUploadContainerSpecPort.fromMap,
        ),
      ),
      predictRoute: pulumi.decodeOptionalInput(
        map['predictRoute'],
        pulumi.decodeString,
      ),
      sharedMemorySizeMb: pulumi.decodeOptionalInput(
        map['sharedMemorySizeMb'],
        pulumi.decodeString,
      ),
      startupProbe: pulumi.decodeOptionalObjectInput(
        map['startupProbe'],
        AiTrainingPipelineModelToUploadContainerSpecStartupProbe.fromMap,
      ),
    );
  }
}
