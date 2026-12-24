// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The environment values to set at runtime.
class const GoogleCloudDatapipelinesV1RuntimeEnvironmentResponse({
  /// Additional experiment flags for the job.
  required final pulumi.Input<List<String>> additionalExperiments,

  /// Additional user labels to be specified for the job. Keys and values should follow the restrictions specified in the [labeling restrictions](https://cloud.google.com/compute/docs/labeling-resources#restrictions) page. An object containing a list of key/value pairs. Example: { "name": "wrench", "mass": "1kg", "count": "3" }.
  required final pulumi.Input<Map<String, String>> additionalUserLabels,

  /// Whether to bypass the safety checks for the job's temporary directory. Use with caution.
  required final pulumi.Input<bool> bypassTempDirValidation,

  /// Whether to enable Streaming Engine for the job.
  required final pulumi.Input<bool> enableStreamingEngine,

  /// Configuration for VM IPs.
  required final pulumi.Input<String> ipConfiguration,

  /// Name for the Cloud KMS key for the job. The key format is: projects//locations//keyRings//cryptoKeys/
  required final pulumi.Input<String> kmsKeyName,

  /// The machine type to use for the job. Defaults to the value from the template if not specified.
  required final pulumi.Input<String> machineType,

  /// The maximum number of Compute Engine instances to be made available to your pipeline during execution, from 1 to 1000.
  required final pulumi.Input<int> maxWorkers,

  /// Network to which VMs will be assigned. If empty or unspecified, the service will use the network "default".
  required final pulumi.Input<String> network,

  /// The initial number of Compute Engine instances for the job.
  required final pulumi.Input<int> numWorkers,

  /// The email address of the service account to run the job as.
  required final pulumi.Input<String> serviceAccountEmail,

  /// Subnetwork to which VMs will be assigned, if desired. You can specify a subnetwork using either a complete URL or an abbreviated path. Expected to be of the form "https://www.googleapis.com/compute/v1/projects/HOST_PROJECT_ID/regions/REGION/subnetworks/SUBNETWORK" or "regions/REGION/subnetworks/SUBNETWORK". If the subnetwork is located in a Shared VPC network, you must use the complete URL.
  required final pulumi.Input<String> subnetwork,

  /// The Cloud Storage path to use for temporary files. Must be a valid Cloud Storage URL, beginning with `gs://`.
  required final pulumi.Input<String> tempLocation,

  /// The Compute Engine region (https://cloud.google.com/compute/docs/regions-zones/regions-zones) in which worker processing should occur, e.g. "us-west1". Mutually exclusive with worker_zone. If neither worker_region nor worker_zone is specified, default to the control plane's region.
  required final pulumi.Input<String> workerRegion,

  /// The Compute Engine zone (https://cloud.google.com/compute/docs/regions-zones/regions-zones) in which worker processing should occur, e.g. "us-west1-a". Mutually exclusive with worker_region. If neither worker_region nor worker_zone is specified, a zone in the control plane's region is chosen based on available capacity. If both `worker_zone` and `zone` are set, `worker_zone` takes precedence.
  required final pulumi.Input<String> workerZone,

  /// The Compute Engine [availability zone](https://cloud.google.com/compute/docs/regions-zones/regions-zones) for launching worker instances to run your pipeline. In the future, worker_zone will take precedence.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalExperiments': additionalExperiments,
      'additionalUserLabels': additionalUserLabels,
      'bypassTempDirValidation': bypassTempDirValidation,
      'enableStreamingEngine': enableStreamingEngine,
      'ipConfiguration': ipConfiguration,
      'kmsKeyName': kmsKeyName,
      'machineType': machineType,
      'maxWorkers': maxWorkers,
      'network': network,
      'numWorkers': numWorkers,
      'serviceAccountEmail': serviceAccountEmail,
      'subnetwork': subnetwork,
      'tempLocation': tempLocation,
      'workerRegion': workerRegion,
      'workerZone': workerZone,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalExperiments: pulumi.decodeInput(
        map['additionalExperiments'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      additionalUserLabels: pulumi.decodeInput(
        map['additionalUserLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      bypassTempDirValidation: pulumi.decodeInput(
        map['bypassTempDirValidation'],
        pulumi.decodeBool,
      ),
      enableStreamingEngine: pulumi.decodeInput(
        map['enableStreamingEngine'],
        pulumi.decodeBool,
      ),
      ipConfiguration: pulumi.decodeInput(
        map['ipConfiguration'],
        pulumi.decodeString,
      ),
      kmsKeyName: pulumi.decodeInput(map['kmsKeyName'], pulumi.decodeString),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      maxWorkers: pulumi.decodeInput(map['maxWorkers'], pulumi.decodeInt),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      numWorkers: pulumi.decodeInput(map['numWorkers'], pulumi.decodeInt),
      serviceAccountEmail: pulumi.decodeInput(
        map['serviceAccountEmail'],
        pulumi.decodeString,
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      tempLocation: pulumi.decodeInput(
        map['tempLocation'],
        pulumi.decodeString,
      ),
      workerRegion: pulumi.decodeInput(
        map['workerRegion'],
        pulumi.decodeString,
      ),
      workerZone: pulumi.decodeInput(map['workerZone'], pulumi.decodeString),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
