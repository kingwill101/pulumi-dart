// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'debug_options.dart';
import 'environment_flex_resource_scheduling_goal.dart';
import 'worker_pool.dart';

/// Describes the environment in which a Dataflow Job runs.
class const Environment({
  /// The type of cluster manager API to use. If unknown or unspecified, the service will attempt to choose a reasonable default. This should be in the form of the API service name, e.g. "compute.googleapis.com".
  final pulumi.Input<String?>? clusterManagerApiService,

  /// The dataset for the current project where various workflow related tables are stored. The supported resource type is: Google BigQuery: bigquery.googleapis.com/{dataset}
  final pulumi.Input<String?>? dataset,

  /// Any debugging options to be supplied to the job.
  final pulumi.Input<DebugOptions?>? debugOptions,

  /// The list of experiments to enable. This field should be used for SDK related experiments and not for service related experiments. The proper field for service related experiments is service_options.
  final pulumi.Input<List<String>?>? experiments,

  /// Which Flexible Resource Scheduling mode to run in.
  final pulumi.Input<EnvironmentFlexResourceSchedulingGoal?>?
  flexResourceSchedulingGoal,

  /// Experimental settings.
  final pulumi.Input<Map<String, String>?>? internalExperiments,

  /// The Cloud Dataflow SDK pipeline options specified by the user. These options are passed through the service and are used to recreate the SDK pipeline options on the worker in a language agnostic and platform independent way.
  final pulumi.Input<Map<String, String>?>? sdkPipelineOptions,

  /// Identity to run virtual machines as. Defaults to the default account.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// If set, contains the Cloud KMS key identifier used to encrypt data at rest, AKA a Customer Managed Encryption Key (CMEK). Format: projects/PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY
  final pulumi.Input<String?>? serviceKmsKeyName,

  /// The list of service options to enable. This field should be used for service related experiments only. These experiments, when graduating to GA, should be replaced by dedicated fields or become default (i.e. always on).
  final pulumi.Input<List<String>?>? serviceOptions,

  /// The prefix of the resources the system should use for temporary storage. The system will append the suffix "/temp-{JOBNAME} to this resource prefix, where {JOBNAME} is the value of the job_name field. The resulting bucket and object prefix is used as the prefix of the resources used to store temporary data needed during the job execution. NOTE: This will override the value in taskrunner_settings. The supported resource type is: Google Cloud Storage: storage.googleapis.com/{bucket}/{object} bucket.storage.googleapis.com/{object}
  final pulumi.Input<String?>? tempStoragePrefix,

  /// A description of the process that generated the request.
  final pulumi.Input<Map<String, String>?>? userAgent,

  /// A structure describing which components and their versions of the service are required in order to run the job.
  final pulumi.Input<Map<String, String>?>? version,

  /// The worker pools. At least one "harness" worker pool must be specified in order for the job to have workers.
  final pulumi.Input<List<WorkerPool>?>? workerPools,

  /// The Compute Engine region (https://cloud.google.com/compute/docs/regions-zones/regions-zones) in which worker processing should occur, e.g. "us-west1". Mutually exclusive with worker_zone. If neither worker_region nor worker_zone is specified, default to the control plane's region.
  final pulumi.Input<String?>? workerRegion,

  /// The Compute Engine zone (https://cloud.google.com/compute/docs/regions-zones/regions-zones) in which worker processing should occur, e.g. "us-west1-a". Mutually exclusive with worker_region. If neither worker_region nor worker_zone is specified, a zone in the control plane's region is chosen based on available capacity.
  final pulumi.Input<String?>? workerZone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterManagerApiService': ?clusterManagerApiService,
      'dataset': ?dataset,
      'debugOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DebugOptions,
            Map<String, dynamic>
          >(debugOptions, (value) => value.toMap()),
      'experiments': ?experiments,
      'flexResourceSchedulingGoal':
          ?pulumi.Input.mapOptionalInputValue<
            EnvironmentFlexResourceSchedulingGoal,
            String
          >(flexResourceSchedulingGoal, (value) => value.wireValue),
      'internalExperiments': ?internalExperiments,
      'sdkPipelineOptions': ?sdkPipelineOptions,
      'serviceAccountEmail': ?serviceAccountEmail,
      'serviceKmsKeyName': ?serviceKmsKeyName,
      'serviceOptions': ?serviceOptions,
      'tempStoragePrefix': ?tempStoragePrefix,
      'userAgent': ?userAgent,
      'version': ?version,
      'workerPools':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkerPool>,
            List<Map<String, dynamic>>
          >(
            workerPools,
            (value) =>
                pulumi.Input.encodeList<WorkerPool, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'workerRegion': ?workerRegion,
      'workerZone': ?workerZone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterManagerApiService: pulumi.decodeOptionalInput(
        map['clusterManagerApiService'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeOptionalInput(map['dataset'], pulumi.decodeString),
      debugOptions: pulumi.decodeOptionalObjectInput(
        map['debugOptions'],
        DebugOptions.fromMap,
      ),
      experiments: pulumi.decodeOptionalInput(
        map['experiments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      flexResourceSchedulingGoal: pulumi.decodeEnumOptionalInput(
        map['flexResourceSchedulingGoal'],
        EnvironmentFlexResourceSchedulingGoal.fromValue,
      ),
      internalExperiments: pulumi.decodeOptionalInput(
        map['internalExperiments'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sdkPipelineOptions: pulumi.decodeOptionalInput(
        map['sdkPipelineOptions'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      serviceKmsKeyName: pulumi.decodeOptionalInput(
        map['serviceKmsKeyName'],
        pulumi.decodeString,
      ),
      serviceOptions: pulumi.decodeOptionalInput(
        map['serviceOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tempStoragePrefix: pulumi.decodeOptionalInput(
        map['tempStoragePrefix'],
        pulumi.decodeString,
      ),
      userAgent: pulumi.decodeOptionalInput(
        map['userAgent'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(
        map['version'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workerPools: pulumi.decodeOptionalInput(
        map['workerPools'],
        (value) => pulumi.decodeObjectList(value, WorkerPool.fromMap),
      ),
      workerRegion: pulumi.decodeOptionalInput(
        map['workerRegion'],
        pulumi.decodeString,
      ),
      workerZone: pulumi.decodeOptionalInput(
        map['workerZone'],
        pulumi.decodeString,
      ),
    );
  }
}
