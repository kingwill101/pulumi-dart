// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_custom_job_job_spec_base_output_directory.dart';
import 'ai_custom_job_job_spec_psc_interface_config.dart';
import 'ai_custom_job_job_spec_scheduling.dart';
import 'ai_custom_job_job_spec_worker_pool_spec.dart';

class const AiCustomJobJobSpec({
  /// The Cloud Storage location to store the output of this CustomJob or HyperparameterTuningJob.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecBaseOutputDirectory?>?
  baseOutputDirectory,

  /// Whether you want Vertex AI to enable access to the customized dashboard in training chief container.
  final pulumi.Input<bool?>? enableDashboardAccess,

  /// Whether you want Vertex AI to enable interactive shell access to training containers.
  final pulumi.Input<bool?>? enableWebAccess,

  /// The Experiment associated with this job.
  /// Format: `projects/{project}/locations/{location}/metadataStores/{metadataStores}/contexts/{experiment-name}`
  final pulumi.Input<String?>? experiment,

  /// The Experiment Run associated with this job.
  /// Format: `projects/{project}/locations/{location}/metadataStores/{metadataStores}/contexts/{experiment-name}-{experiment-run-name}`
  final pulumi.Input<String?>? experimentRun,

  /// The name of the Model resources for which to generate a mapping to artifact URIs. Applicable only to some of the Google-provided custom jobs.
  /// Format: `projects/{project}/locations/{location}/models/{model}`
  /// In order to retrieve a specific version of the model, also provide the version ID or version alias.
  /// Example: `projects/{project}/locations/{location}/models/{model}@2` or `projects/{project}/locations/{location}/models/{model}@golden`
  /// If no version ID or alias is specified, the "default" version will be returned.
  final pulumi.Input<List<String>?>? models,

  /// The full name of the Compute Engine network to which the Job should be peered.
  final pulumi.Input<String?>? network,

  /// The ID of the PersistentResource in the same Project and Location which to run.
  /// If this is specified, the job will be run on existing machines held by the PersistentResource instead of on-demand short-live machines.
  /// The network and CMEK configs on the job should be consistent with those on the PersistentResource, otherwise, the job will be rejected.
  final pulumi.Input<String?>? persistentResourceId,

  /// The ID of the location to store protected artifacts. e.g. us-central1. Populate only when the location is different than CustomJob location.
  final pulumi.Input<String?>? protectedArtifactLocationId,

  /// Configuration for PSC-I for CustomJob.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecPscInterfaceConfig?>? pscInterfaceConfig,

  /// A list of names for the reserved ip ranges under the VPC network that can be used for this job.
  final pulumi.Input<List<String>?>? reservedIpRanges,

  /// Scheduling options for a CustomJob.
  /// Structure is documented below.
  final pulumi.Input<AiCustomJobJobSpecScheduling?>? scheduling,

  /// Specifies the service account for workload run-as account.
  final pulumi.Input<String?>? serviceAccount,

  /// The name of a Vertex AI Tensorboard resource to which this CustomJob will upload Tensorboard logs.
  final pulumi.Input<String?>? tensorboard,

  /// The spec of the worker pools including machine type and Docker image.
  /// All worker pools except the first one are optional and can be skipped by providing an empty value.
  /// Structure is documented below.
  required final pulumi.Input<List<AiCustomJobJobSpecWorkerPoolSpec>>
  workerPoolSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseOutputDirectory':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecBaseOutputDirectory,
            Map<String, dynamic>
          >(baseOutputDirectory, (value) => value.toMap()),
      'enableDashboardAccess': ?enableDashboardAccess,
      'enableWebAccess': ?enableWebAccess,
      'experiment': ?experiment,
      'experimentRun': ?experimentRun,
      'models': ?models,
      'network': ?network,
      'persistentResourceId': ?persistentResourceId,
      'protectedArtifactLocationId': ?protectedArtifactLocationId,
      'pscInterfaceConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecPscInterfaceConfig,
            Map<String, dynamic>
          >(pscInterfaceConfig, (value) => value.toMap()),
      'reservedIpRanges': ?reservedIpRanges,
      'scheduling':
          ?pulumi.Input.mapOptionalInputValue<
            AiCustomJobJobSpecScheduling,
            Map<String, dynamic>
          >(scheduling, (value) => value.toMap()),
      'serviceAccount': ?serviceAccount,
      'tensorboard': ?tensorboard,
      'workerPoolSpecs':
          pulumi.Input.mapInputValue<
            List<AiCustomJobJobSpecWorkerPoolSpec>,
            List<Map<String, dynamic>>
          >(
            workerPoolSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  AiCustomJobJobSpecWorkerPoolSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      baseOutputDirectory: pulumi.decodeOptionalObjectInput(
        map['baseOutputDirectory'],
        AiCustomJobJobSpecBaseOutputDirectory.fromMap,
      ),
      enableDashboardAccess: pulumi.decodeOptionalInput(
        map['enableDashboardAccess'],
        pulumi.decodeBool,
      ),
      enableWebAccess: pulumi.decodeOptionalInput(
        map['enableWebAccess'],
        pulumi.decodeBool,
      ),
      experiment: pulumi.decodeOptionalInput(
        map['experiment'],
        pulumi.decodeString,
      ),
      experimentRun: pulumi.decodeOptionalInput(
        map['experimentRun'],
        pulumi.decodeString,
      ),
      models: pulumi.decodeOptionalInput(
        map['models'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      persistentResourceId: pulumi.decodeOptionalInput(
        map['persistentResourceId'],
        pulumi.decodeString,
      ),
      protectedArtifactLocationId: pulumi.decodeOptionalInput(
        map['protectedArtifactLocationId'],
        pulumi.decodeString,
      ),
      pscInterfaceConfig: pulumi.decodeOptionalObjectInput(
        map['pscInterfaceConfig'],
        AiCustomJobJobSpecPscInterfaceConfig.fromMap,
      ),
      reservedIpRanges: pulumi.decodeOptionalInput(
        map['reservedIpRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      scheduling: pulumi.decodeOptionalObjectInput(
        map['scheduling'],
        AiCustomJobJobSpecScheduling.fromMap,
      ),
      serviceAccount: pulumi.decodeOptionalInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      tensorboard: pulumi.decodeOptionalInput(
        map['tensorboard'],
        pulumi.decodeString,
      ),
      workerPoolSpecs: pulumi.decodeInput(
        map['workerPoolSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          AiCustomJobJobSpecWorkerPoolSpec.fromMap,
        ),
      ),
    );
  }
}
