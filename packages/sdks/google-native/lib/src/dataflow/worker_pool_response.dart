// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_settings_response.dart';
import 'disk_response.dart';
import 'package_response.dart';
import 'sdk_harness_container_image_response.dart';
import 'task_runner_settings_response.dart';

/// Describes one particular pool of Cloud Dataflow workers to be instantiated by the Cloud Dataflow service in order to perform the computations required by a job. Note that a workflow job may use multiple pools, in order to match the various computational requirements of the various stages of the job.
class const WorkerPoolResponse({
  /// Settings for autoscaling of this WorkerPool.
  required final pulumi.Input<AutoscalingSettingsResponse> autoscalingSettings,

  /// Data disks that are used by a VM in this workflow.
  required final pulumi.Input<List<DiskResponse>> dataDisks,

  /// The default package set to install. This allows the service to select a default set of packages which are useful to worker harnesses written in a particular language.
  required final pulumi.Input<String> defaultPackageSet,

  /// Size of root disk for VMs, in GB. If zero or unspecified, the service will attempt to choose a reasonable default.
  required final pulumi.Input<int> diskSizeGb,

  /// Fully qualified source image for disks.
  required final pulumi.Input<String> diskSourceImage,

  /// Type of root disk for VMs. If empty or unspecified, the service will attempt to choose a reasonable default.
  required final pulumi.Input<String> diskType,

  /// Configuration for VM IPs.
  required final pulumi.Input<String> ipConfiguration,

  /// The kind of the worker pool; currently only `harness` and `shuffle` are supported.
  required final pulumi.Input<String> kind,

  /// Machine type (e.g. "n1-standard-1"). If empty or unspecified, the service will attempt to choose a reasonable default.
  required final pulumi.Input<String> machineType,

  /// Metadata to set on the Google Compute Engine VMs.
  required final pulumi.Input<Map<String, String>> metadata,

  /// Network to which VMs will be assigned. If empty or unspecified, the service will use the network "default".
  required final pulumi.Input<String> network,

  /// The number of threads per worker harness. If empty or unspecified, the service will choose a number of threads (according to the number of cores on the selected machine type for batch, or 1 by convention for streaming).
  required final pulumi.Input<int> numThreadsPerWorker,

  /// Number of Google Compute Engine workers in this pool needed to execute the job. If zero or unspecified, the service will attempt to choose a reasonable default.
  required final pulumi.Input<int> numWorkers,

  /// The action to take on host maintenance, as defined by the Google Compute Engine API.
  required final pulumi.Input<String> onHostMaintenance,

  /// Packages to be installed on workers.
  required final pulumi.Input<List<PackageResponse>> packages,

  /// Extra arguments for this worker pool.
  required final pulumi.Input<Map<String, String>> poolArgs,

  /// Set of SDK harness containers needed to execute this pipeline. This will only be set in the Fn API path. For non-cross-language pipelines this should have only one entry. Cross-language pipelines will have two or more entries.
  required final pulumi.Input<List<SdkHarnessContainerImageResponse>>
  sdkHarnessContainerImages,

  /// Subnetwork to which VMs will be assigned, if desired. Expected to be of the form "regions/REGION/subnetworks/SUBNETWORK".
  required final pulumi.Input<String> subnetwork,

  /// Settings passed through to Google Compute Engine workers when using the standard Dataflow task runner. Users should ignore this field.
  required final pulumi.Input<TaskRunnerSettingsResponse> taskrunnerSettings,

  /// Sets the policy for determining when to turndown worker pool. Allowed values are: `TEARDOWN_ALWAYS`, `TEARDOWN_ON_SUCCESS`, and `TEARDOWN_NEVER`. `TEARDOWN_ALWAYS` means workers are always torn down regardless of whether the job succeeds. `TEARDOWN_ON_SUCCESS` means workers are torn down if the job succeeds. `TEARDOWN_NEVER` means the workers are never torn down. If the workers are not torn down by the service, they will continue to run and use Google Compute Engine VM resources in the user's project until they are explicitly terminated by the user. Because of this, Google recommends using the `TEARDOWN_ALWAYS` policy except for small, manually supervised test jobs. If unknown or unspecified, the service will attempt to choose a reasonable default.
  required final pulumi.Input<String> teardownPolicy,

  /// Docker container image that executes the Cloud Dataflow worker harness, residing in Google Container Registry. Deprecated for the Fn API path. Use sdk_harness_container_images instead.
  required final pulumi.Input<String> workerHarnessContainerImage,

  /// Zone to run the worker pools in. If empty or unspecified, the service will attempt to choose a reasonable default.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSettings':
          pulumi.Input.mapInputValue<
            AutoscalingSettingsResponse,
            Map<String, dynamic>
          >(autoscalingSettings, (value) => value.toMap()),
      'dataDisks':
          pulumi.Input.mapInputValue<
            List<DiskResponse>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) =>
                pulumi.Input.encodeList<DiskResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'defaultPackageSet': defaultPackageSet,
      'diskSizeGb': diskSizeGb,
      'diskSourceImage': diskSourceImage,
      'diskType': diskType,
      'ipConfiguration': ipConfiguration,
      'kind': kind,
      'machineType': machineType,
      'metadata': metadata,
      'network': network,
      'numThreadsPerWorker': numThreadsPerWorker,
      'numWorkers': numWorkers,
      'onHostMaintenance': onHostMaintenance,
      'packages':
          pulumi.Input.mapInputValue<
            List<PackageResponse>,
            List<Map<String, dynamic>>
          >(
            packages,
            (value) =>
                pulumi.Input.encodeList<PackageResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'poolArgs': poolArgs,
      'sdkHarnessContainerImages':
          pulumi.Input.mapInputValue<
            List<SdkHarnessContainerImageResponse>,
            List<Map<String, dynamic>>
          >(
            sdkHarnessContainerImages,
            (value) =>
                pulumi.Input.encodeList<
                  SdkHarnessContainerImageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetwork': subnetwork,
      'taskrunnerSettings':
          pulumi.Input.mapInputValue<
            TaskRunnerSettingsResponse,
            Map<String, dynamic>
          >(taskrunnerSettings, (value) => value.toMap()),
      'teardownPolicy': teardownPolicy,
      'workerHarnessContainerImage': workerHarnessContainerImage,
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSettings: pulumi.decodeObjectInput(
        map['autoscalingSettings'],
        AutoscalingSettingsResponse.fromMap,
      ),
      dataDisks: pulumi.decodeInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, DiskResponse.fromMap),
      ),
      defaultPackageSet: pulumi.decodeInput(
        map['defaultPackageSet'],
        pulumi.decodeString,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeInt),
      diskSourceImage: pulumi.decodeInput(
        map['diskSourceImage'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      ipConfiguration: pulumi.decodeInput(
        map['ipConfiguration'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      metadata: pulumi.decodeInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      network: pulumi.decodeInput(map['network'], pulumi.decodeString),
      numThreadsPerWorker: pulumi.decodeInput(
        map['numThreadsPerWorker'],
        pulumi.decodeInt,
      ),
      numWorkers: pulumi.decodeInput(map['numWorkers'], pulumi.decodeInt),
      onHostMaintenance: pulumi.decodeInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      packages: pulumi.decodeInput(
        map['packages'],
        (value) => pulumi.decodeObjectList(value, PackageResponse.fromMap),
      ),
      poolArgs: pulumi.decodeInput(
        map['poolArgs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sdkHarnessContainerImages: pulumi.decodeInput(
        map['sdkHarnessContainerImages'],
        (value) => pulumi.decodeObjectList(
          value,
          SdkHarnessContainerImageResponse.fromMap,
        ),
      ),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      taskrunnerSettings: pulumi.decodeObjectInput(
        map['taskrunnerSettings'],
        TaskRunnerSettingsResponse.fromMap,
      ),
      teardownPolicy: pulumi.decodeInput(
        map['teardownPolicy'],
        pulumi.decodeString,
      ),
      workerHarnessContainerImage: pulumi.decodeInput(
        map['workerHarnessContainerImage'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
