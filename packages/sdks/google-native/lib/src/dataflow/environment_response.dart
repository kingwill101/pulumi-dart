// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'debug_options_response.dart';
import 'worker_pool_response.dart';

/// Describes the environment in which a Dataflow Job runs.
class const EnvironmentResponse({
  /// The type of cluster manager API to use. If unknown or unspecified, the service will attempt to choose a reasonable default. This should be in the form of the API service name, e.g. "compute.googleapis.com".
  required final pulumi.Input<String> clusterManagerApiService,

  /// The dataset for the current project where various workflow related tables are stored. The supported resource type is: Google BigQuery: bigquery.googleapis.com/{dataset}
  required final pulumi.Input<String> dataset,

  /// Any debugging options to be supplied to the job.
  required final pulumi.Input<DebugOptionsResponse> debugOptions,

  /// The list of experiments to enable. This field should be used for SDK related experiments and not for service related experiments. The proper field for service related experiments is service_options.
  required final pulumi.Input<List<String>> experiments,

  /// Which Flexible Resource Scheduling mode to run in.
  required final pulumi.Input<String> flexResourceSchedulingGoal,

  /// Experimental settings.
  required final pulumi.Input<Map<String, String>> internalExperiments,

  /// The Cloud Dataflow SDK pipeline options specified by the user. These options are passed through the service and are used to recreate the SDK pipeline options on the worker in a language agnostic and platform independent way.
  required final pulumi.Input<Map<String, String>> sdkPipelineOptions,

  /// Identity to run virtual machines as. Defaults to the default account.
  required final pulumi.Input<String> serviceAccountEmail,

  /// If set, contains the Cloud KMS key identifier used to encrypt data at rest, AKA a Customer Managed Encryption Key (CMEK). Format: projects/PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY
  required final pulumi.Input<String> serviceKmsKeyName,

  /// The list of service options to enable. This field should be used for service related experiments only. These experiments, when graduating to GA, should be replaced by dedicated fields or become default (i.e. always on).
  required final pulumi.Input<List<String>> serviceOptions,

  /// The shuffle mode used for the job.
  required final pulumi.Input<String> shuffleMode,

  /// The prefix of the resources the system should use for temporary storage. The system will append the suffix "/temp-{JOBNAME} to this resource prefix, where {JOBNAME} is the value of the job_name field. The resulting bucket and object prefix is used as the prefix of the resources used to store temporary data needed during the job execution. NOTE: This will override the value in taskrunner_settings. The supported resource type is: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  required final pulumi.Input<String> tempStoragePrefix,

  /// Whether the job uses the new streaming engine billing model based on resource usage.
  required final pulumi.Input<bool> useStreamingEngineResourceBasedBilling,

  /// A description of the process that generated the request.
  required final pulumi.Input<Map<String, String>> userAgent,

  /// A structure describing which components and their versions of the service are required in order to run the job.
  required final pulumi.Input<Map<String, String>> version,

  /// The worker pools. At least one "harness" worker pool must be specified in order for the job to have workers.
  required final pulumi.Input<List<WorkerPoolResponse>> workerPools,

  /// The Compute Engine region (https://cloud.google.com/compute/docs/regions-zones/regions-zones) in which worker processing should occur, e.g. "us-west1". Mutually exclusive with worker_zone. If neither worker_region nor worker_zone is specified, default to the control plane's region.
  required final pulumi.Input<String> workerRegion,

  /// The Compute Engine zone (https://cloud.google.com/compute/docs/regions-zones/regions-zones) in which worker processing should occur, e.g. "us-west1-a". Mutually exclusive with worker_region. If neither worker_region nor worker_zone is specified, a zone in the control plane's region is chosen based on available capacity.
  required final pulumi.Input<String> workerZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterManagerApiService': clusterManagerApiService,
      'dataset': dataset,
      'debugOptions':
          pulumi.Input.mapInputValue<
            DebugOptionsResponse,
            Map<String, dynamic>
          >(debugOptions, (value) => value.toMap()),
      'experiments': experiments,
      'flexResourceSchedulingGoal': flexResourceSchedulingGoal,
      'internalExperiments': internalExperiments,
      'sdkPipelineOptions': sdkPipelineOptions,
      'serviceAccountEmail': serviceAccountEmail,
      'serviceKmsKeyName': serviceKmsKeyName,
      'serviceOptions': serviceOptions,
      'shuffleMode': shuffleMode,
      'tempStoragePrefix': tempStoragePrefix,
      'useStreamingEngineResourceBasedBilling':
          useStreamingEngineResourceBasedBilling,
      'userAgent': userAgent,
      'version': version,
      'workerPools':
          pulumi.Input.mapInputValue<
            List<WorkerPoolResponse>,
            List<Map<String, dynamic>>
          >(
            workerPools,
            (value) =>
                pulumi.Input.encodeList<
                  WorkerPoolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'workerRegion': workerRegion,
      'workerZone': workerZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterManagerApiService: pulumi.decodeInput(
        map['clusterManagerApiService'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      debugOptions: pulumi.decodeObjectInput(
        map['debugOptions'],
        DebugOptionsResponse.fromMap,
      ),
      experiments: pulumi.decodeInput(
        map['experiments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      flexResourceSchedulingGoal: pulumi.decodeInput(
        map['flexResourceSchedulingGoal'],
        pulumi.decodeString,
      ),
      internalExperiments: pulumi.decodeInput(
        map['internalExperiments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sdkPipelineOptions: pulumi.decodeInput(
        map['sdkPipelineOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      serviceKmsKeyName: pulumi.decodeInput(
        map['serviceKmsKeyName'],
        pulumi.decodeString,
      ),
      serviceOptions: pulumi.decodeInput(
        map['serviceOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      shuffleMode: pulumi.decodeInput(map['shuffleMode'], pulumi.decodeString),
      tempStoragePrefix: pulumi.decodeInput(
        map['tempStoragePrefix'],
        pulumi.decodeString,
      ),
      useStreamingEngineResourceBasedBilling: pulumi.decodeInput(
        map['useStreamingEngineResourceBasedBilling'],
        pulumi.decodeBool,
      ),
      userAgent: pulumi.decodeInput(
        map['userAgent'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerPools: pulumi.decodeInput(
        map['workerPools'],
        (value) => pulumi.decodeObjectList(value, WorkerPoolResponse.fromMap),
      ),
      workerRegion: pulumi.decodeInput(
        map['workerRegion'],
        pulumi.decodeString,
      ),
      workerZone: pulumi.decodeInput(map['workerZone'], pulumi.decodeString),
    );
  }
}
