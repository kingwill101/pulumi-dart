// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_aiplatform_v1beta1_gcs_destination_response.dart';
import 'google_cloud_aiplatform_v1beta1_scheduling_response.dart';
import 'google_cloud_aiplatform_v1beta1_worker_pool_spec_response.dart';

/// Represents the spec of a CustomJob.
class const GoogleCloudAiplatformV1beta1CustomJobSpecResponse({
  /// The Cloud Storage location to store the output of this CustomJob or HyperparameterTuningJob. For HyperparameterTuningJob, the baseOutputDirectory of each child CustomJob backing a Trial is set to a subdirectory of name id under its parent HyperparameterTuningJob's baseOutputDirectory. The following Vertex AI environment variables will be passed to containers or python modules when this field is set: For CustomJob: * AIP_MODEL_DIR = `/model/` * AIP_CHECKPOINT_DIR = `/checkpoints/` * AIP_TENSORBOARD_LOG_DIR = `/logs/` For CustomJob backing a Trial of HyperparameterTuningJob: * AIP_MODEL_DIR = `//model/` * AIP_CHECKPOINT_DIR = `//checkpoints/` * AIP_TENSORBOARD_LOG_DIR = `//logs/`
  required final pulumi.Input<
    GoogleCloudAiplatformV1beta1GcsDestinationResponse
  >
  baseOutputDirectory,

  /// Optional. Whether you want Vertex AI to enable access to the customized dashboard in training chief container. If set to `true`, you can access the dashboard at the URIs given by CustomJob.web_access_uris or Trial.web_access_uris (within HyperparameterTuningJob.trials).
  required final pulumi.Input<bool> enableDashboardAccess,

  /// Optional. Whether you want Vertex AI to enable [interactive shell access](https://cloud.google.com/vertex-ai/docs/training/monitor-debug-interactive-shell) to training containers. If set to `true`, you can access interactive shells at the URIs given by CustomJob.web_access_uris or Trial.web_access_uris (within HyperparameterTuningJob.trials).
  required final pulumi.Input<bool> enableWebAccess,

  /// Optional. The Experiment associated with this job. Format: `projects/{project}/locations/{location}/metadataStores/{metadataStores}/contexts/{experiment-name}`
  required final pulumi.Input<String> experiment,

  /// Optional. The Experiment Run associated with this job. Format: `projects/{project}/locations/{location}/metadataStores/{metadataStores}/contexts/{experiment-name}-{experiment-run-name}`
  required final pulumi.Input<String> experimentRun,

  /// Optional. The full name of the Compute Engine [network](/compute/docs/networks-and-firewalls#networks) to which the Job should be peered. For example, `projects/12345/global/networks/myVPC`. [Format](/compute/docs/reference/rest/v1/networks/insert) is of the form `projects/{project}/global/networks/{network}`. Where {project} is a project number, as in `12345`, and {network} is a network name. To specify this field, you must have already [configured VPC Network Peering for Vertex AI](https://cloud.google.com/vertex-ai/docs/general/vpc-peering). If this field is left unspecified, the job is not peered with any network.
  required final pulumi.Input<String> network,

  /// Optional. The ID of the PersistentResource in the same Project and Location which to run If this is specified, the job will be run on existing machines held by the PersistentResource instead of on-demand short-live machines. The network and CMEK configs on the job should be consistent with those on the PersistentResource, otherwise, the job will be rejected.
  required final pulumi.Input<String> persistentResourceId,

  /// The ID of the location to store protected artifacts. e.g. us-central1. Populate only when the location is different than CustomJob location. List of supported locations: https://cloud.google.com/vertex-ai/docs/general/locations
  required final pulumi.Input<String> protectedArtifactLocationId,

  /// Optional. A list of names for the reserved ip ranges under the VPC network that can be used for this job. If set, we will deploy the job within the provided ip ranges. Otherwise, the job will be deployed to any ip ranges under the provided VPC network. Example: ['vertex-ai-ip-range'].
  required final pulumi.Input<List<String>> reservedIpRanges,

  /// Scheduling options for a CustomJob.
  required final pulumi.Input<GoogleCloudAiplatformV1beta1SchedulingResponse>
  scheduling,

  /// Specifies the service account for workload run-as account. Users submitting jobs must have act-as permission on this run-as account. If unspecified, the [Vertex AI Custom Code Service Agent](https://cloud.google.com/vertex-ai/docs/general/access-control#service-agents) for the CustomJob's project is used.
  required final pulumi.Input<String> serviceAccount,

  /// Optional. The name of a Vertex AI Tensorboard resource to which this CustomJob will upload Tensorboard logs. Format: `projects/{project}/locations/{location}/tensorboards/{tensorboard}`
  required final pulumi.Input<String> tensorboard,

  /// The spec of the worker pools including machine type and Docker image. All worker pools except the first one are optional and can be skipped by providing an empty value.
  required final pulumi.Input<
    List<GoogleCloudAiplatformV1beta1WorkerPoolSpecResponse>
  >
  workerPoolSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseOutputDirectory':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1GcsDestinationResponse,
            Map<String, dynamic>
          >(baseOutputDirectory, (value) => value.toMap()),
      'enableDashboardAccess': enableDashboardAccess,
      'enableWebAccess': enableWebAccess,
      'experiment': experiment,
      'experimentRun': experimentRun,
      'network': network,
      'persistentResourceId': persistentResourceId,
      'protectedArtifactLocationId': protectedArtifactLocationId,
      'reservedIpRanges': reservedIpRanges,
      'scheduling':
          pulumi.Input.mapInputValue<
            GoogleCloudAiplatformV1beta1SchedulingResponse,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceAccount': serviceAccount,
      'tensorboard': tensorboard,
      'workerPoolSpecs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudAiplatformV1beta1WorkerPoolSpecResponse>,
            List<Map<String, dynamic>>
          >(
            workerPoolSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudAiplatformV1beta1WorkerPoolSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseOutputDirectory: pulumi.decodeObjectInput(
        map['baseOutputDirectory'],
        GoogleCloudAiplatformV1beta1GcsDestinationResponse.fromMap,
      ),
      enableDashboardAccess: pulumi.decodeInput(
        map['enableDashboardAccess'],
        pulumi.decodeBool,
      ),
      enableWebAccess: pulumi.decodeInput(
        map['enableWebAccess'],
        pulumi.decodeBool,
      ),
      experiment: pulumi.decodeInput(map['experiment'], pulumi.decodeString),
      experimentRun: pulumi.decodeInput(
        map['experimentRun'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      persistentResourceId: pulumi.decodeInput(
        map['persistentResourceId'],
        pulumi.decodeString,
      ),
      protectedArtifactLocationId: pulumi.decodeInput(
        map['protectedArtifactLocationId'],
        pulumi.decodeString,
      ),
      reservedIpRanges: pulumi.decodeInput(
        map['reservedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduling: pulumi.decodeObjectInput(
        map['scheduling'],
        GoogleCloudAiplatformV1beta1SchedulingResponse.fromMap,
      ),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      tensorboard: pulumi.decodeInput(map['tensorboard'], pulumi.decodeString),
      workerPoolSpecs: pulumi.decodeInput(
        map['workerPoolSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudAiplatformV1beta1WorkerPoolSpecResponse.fromMap,
        ),
      ),
    );
  }
}
