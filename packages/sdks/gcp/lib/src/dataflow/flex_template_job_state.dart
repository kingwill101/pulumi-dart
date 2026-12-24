// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FlexTemplateJob resources.
class const FlexTemplateJobState({
  /// List of experiments that should be used by the job. An example value is `["enableStackdriverAgentMetrics"]`.
  final pulumi.Input<List<String>?>? additionalExperiments,

  /// List of pipeline options that should be used by the job. An example value is `["numberOfWorkerHarnessThreads=20"]`.
  final pulumi.Input<List<String>?>? additionalPipelineOptions,

  /// The algorithm to use for autoscaling.
  final pulumi.Input<String?>? autoscalingAlgorithm,

  /// The GCS path to the Dataflow job Flex
  /// Template.
  final pulumi.Input<String?>? containerSpecGcsPath,

  /// If true, if a 409 AlreadyExists error is returned on create, the provider will ignore it and adopt the existing resource.
  ///
  /// - - -
  final pulumi.Input<bool?>? createIgnoreAlreadyExists,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to "DELETE".
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// Immutable. Indicates if the job should use the streaming engine feature.
  final pulumi.Input<bool?>? enableStreamingEngine,

  /// The configuration for VM IPs.  Options are `"WORKER_IP_PUBLIC"` or `"WORKER_IP_PRIVATE"`.
  final pulumi.Input<String?>? ipConfiguration,

  /// The unique ID of this job.
  final pulumi.Input<String?>? jobId,

  /// The name for the Cloud KMS key for the job. Key format is: `projects/PROJECT_ID/locations/LOCATION/keyRings/KEY_RING/cryptoKeys/KEY`
  final pulumi.Input<String?>? kmsKeyName,

  /// User labels to be specified for the job. Keys and values
  /// should follow the restrictions specified in the [labeling restrictions](https://cloud.google.com/compute/docs/labeling-resources#restrictions)
  /// page.
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration. Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The machine type to use for launching the job. The default is n1-standard-1.
  final pulumi.Input<String?>? launcherMachineType,

  /// The machine type to use for the job.
  final pulumi.Input<String?>? machineType,

  /// Immutable. The maximum number of Google Compute Engine instances to be made available to your pipeline during execution, from 1 to 1000.
  final pulumi.Input<int?>? maxWorkers,

  /// Immutable. A unique name for the resource, required by Dataflow.
  final pulumi.Input<String?>? name,

  /// The network to which VMs will be assigned. If it is not provided, "default" will be used.
  final pulumi.Input<String?>? network,

  /// Immutable. The initial number of Google Compute Engine instances for the job.
  final pulumi.Input<int?>? numWorkers,

  /// One of "drain" or "cancel". Specifies behavior of
  /// deletion during `pulumi destroy`.  See above note.
  final pulumi.Input<String?>? onDelete,

  /// **Template specific** Key/Value pairs to be forwarded to the pipeline's options; keys are
  /// case-sensitive based on the language on which the pipeline is coded, mostly Java.
  /// **Note**: do not configure Dataflow options here in parameters.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The project in which the resource belongs. If it is not
  /// provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// Immutable. The region in which the created job should run.
  final pulumi.Input<String?>? region,

  /// Docker registry location of container image to use for the 'worker harness. Default is the container for the version of the SDK. Note this field is only valid for portable pipelines.
  final pulumi.Input<String?>? sdkContainerImage,

  /// Service account email to run the workers as. This should be just an email e.g. `myserviceaccount@myproject.iam.gserviceaccount.com`. Do not include any `serviceAccount:` or other prefix.
  final pulumi.Input<String?>? serviceAccountEmail,

  /// If set to `true`, terraform will
  /// treat `DRAINING` and `CANCELLING` as terminal states when deleting the resource,
  /// and will remove the resource from terraform state and move on.  See above note.
  final pulumi.Input<bool?>? skipWaitOnJobTermination,

  /// The Cloud Storage path to use for staging files. Must be a valid Cloud Storage URL, beginning with gs://.
  final pulumi.Input<String?>? stagingLocation,

  /// The current state of the resource, selected from the [JobState enum](https://cloud.google.com/dataflow/docs/reference/rest/v1b3/projects.jobs#Job.JobState)
  final pulumi.Input<String?>? state,

  /// The subnetwork to which VMs will be assigned. Should be of the form "regions/REGION/subnetworks/SUBNETWORK".
  final pulumi.Input<String?>? subnetwork,

  /// The Cloud Storage path to use for temporary files. Must be a valid Cloud Storage URL, beginning with gs://.
  final pulumi.Input<String?>? tempLocation,

  /// Only applicable when updating a pipeline. Map of transform name prefixes of the job to be replaced with the corresponding name prefixes of the new job.Only applicable when updating a pipeline. Map of transform name prefixes of the job to be replaced with the corresponding name prefixes of the new job.
  final pulumi.Input<Map<String, String>?>? transformNameMapping,

  /// The type of this job, selected from the JobType enum.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExperiments': ?additionalExperiments,
      'additionalPipelineOptions': ?additionalPipelineOptions,
      'autoscalingAlgorithm': ?autoscalingAlgorithm,
      'containerSpecGcsPath': ?containerSpecGcsPath,
      'createIgnoreAlreadyExists': ?createIgnoreAlreadyExists,
      'deletionPolicy': ?deletionPolicy,
      'effectiveLabels': ?effectiveLabels,
      'enableStreamingEngine': ?enableStreamingEngine,
      'ipConfiguration': ?ipConfiguration,
      'jobId': ?jobId,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'launcherMachineType': ?launcherMachineType,
      'machineType': ?machineType,
      'maxWorkers': ?maxWorkers,
      'name': ?name,
      'network': ?network,
      'numWorkers': ?numWorkers,
      'onDelete': ?onDelete,
      'parameters': ?parameters,
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'sdkContainerImage': ?sdkContainerImage,
      'serviceAccountEmail': ?serviceAccountEmail,
      'skipWaitOnJobTermination': ?skipWaitOnJobTermination,
      'stagingLocation': ?stagingLocation,
      'state': ?state,
      'subnetwork': ?subnetwork,
      'tempLocation': ?tempLocation,
      'transformNameMapping': ?transformNameMapping,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExperiments: pulumi.decodeOptionalInput(
        map['additionalExperiments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      additionalPipelineOptions: pulumi.decodeOptionalInput(
        map['additionalPipelineOptions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      autoscalingAlgorithm: pulumi.decodeOptionalInput(
        map['autoscalingAlgorithm'],
        pulumi.decodeString,
      ),
      containerSpecGcsPath: pulumi.decodeOptionalInput(
        map['containerSpecGcsPath'],
        pulumi.decodeString,
      ),
      createIgnoreAlreadyExists: pulumi.decodeOptionalInput(
        map['createIgnoreAlreadyExists'],
        pulumi.decodeBool,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      enableStreamingEngine: pulumi.decodeOptionalInput(
        map['enableStreamingEngine'],
        pulumi.decodeBool,
      ),
      ipConfiguration: pulumi.decodeOptionalInput(
        map['ipConfiguration'],
        pulumi.decodeString,
      ),
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      launcherMachineType: pulumi.decodeOptionalInput(
        map['launcherMachineType'],
        pulumi.decodeString,
      ),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      maxWorkers: pulumi.decodeOptionalInput(
        map['maxWorkers'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      numWorkers: pulumi.decodeOptionalInput(
        map['numWorkers'],
        pulumi.decodeInt,
      ),
      onDelete: pulumi.decodeOptionalInput(
        map['onDelete'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sdkContainerImage: pulumi.decodeOptionalInput(
        map['sdkContainerImage'],
        pulumi.decodeString,
      ),
      serviceAccountEmail: pulumi.decodeOptionalInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      skipWaitOnJobTermination: pulumi.decodeOptionalInput(
        map['skipWaitOnJobTermination'],
        pulumi.decodeBool,
      ),
      stagingLocation: pulumi.decodeOptionalInput(
        map['stagingLocation'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      tempLocation: pulumi.decodeOptionalInput(
        map['tempLocation'],
        pulumi.decodeString,
      ),
      transformNameMapping: pulumi.decodeOptionalInput(
        map['transformNameMapping'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
