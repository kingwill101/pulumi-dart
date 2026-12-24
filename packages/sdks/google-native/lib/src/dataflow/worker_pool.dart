// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscaling_settings.dart';
import 'disk.dart';
import 'package.dart';
import 'sdk_harness_container_image.dart';
import 'task_runner_settings.dart';
import 'worker_pool_default_package_set.dart';
import 'worker_pool_ip_configuration.dart';
import 'worker_pool_teardown_policy.dart';

/// Describes one particular pool of Cloud Dataflow workers to be instantiated by the Cloud Dataflow service in order to perform the computations required by a job. Note that a workflow job may use multiple pools, in order to match the various computational requirements of the various stages of the job.
class const WorkerPool({
  /// Settings for autoscaling of this WorkerPool.
  final pulumi.Input<AutoscalingSettings?>? autoscalingSettings,

  /// Data disks that are used by a VM in this workflow.
  final pulumi.Input<List<Disk>?>? dataDisks,

  /// The default package set to install. This allows the service to select a default set of packages which are useful to worker harnesses written in a particular language.
  final pulumi.Input<WorkerPoolDefaultPackageSet?>? defaultPackageSet,

  /// Size of root disk for VMs, in GB. If zero or unspecified, the service will attempt to choose a reasonable default.
  final pulumi.Input<int?>? diskSizeGb,

  /// Fully qualified source image for disks.
  final pulumi.Input<String?>? diskSourceImage,

  /// Type of root disk for VMs. If empty or unspecified, the service will attempt to choose a reasonable default.
  final pulumi.Input<String?>? diskType,

  /// Configuration for VM IPs.
  final pulumi.Input<WorkerPoolIpConfiguration?>? ipConfiguration,

  /// The kind of the worker pool; currently only `harness` and `shuffle` are supported.
  final pulumi.Input<String?>? kind,

  /// Machine type (e.g. "n1-standard-1"). If empty or unspecified, the service will attempt to choose a reasonable default.
  final pulumi.Input<String?>? machineType,

  /// Metadata to set on the Google Compute Engine VMs.
  final pulumi.Input<Map<String, String>?>? metadata,

  /// Network to which VMs will be assigned. If empty or unspecified, the service will use the network "default".
  final pulumi.Input<String?>? network,

  /// The number of threads per worker harness. If empty or unspecified, the service will choose a number of threads (according to the number of cores on the selected machine type for batch, or 1 by convention for streaming).
  final pulumi.Input<int?>? numThreadsPerWorker,

  /// Number of Google Compute Engine workers in this pool needed to execute the job. If zero or unspecified, the service will attempt to choose a reasonable default.
  final pulumi.Input<int?>? numWorkers,

  /// The action to take on host maintenance, as defined by the Google Compute Engine API.
  final pulumi.Input<String?>? onHostMaintenance,

  /// Packages to be installed on workers.
  final pulumi.Input<List<Package>?>? packages,

  /// Extra arguments for this worker pool.
  final pulumi.Input<Map<String, String>?>? poolArgs,

  /// Set of SDK harness containers needed to execute this pipeline. This will only be set in the Fn API path. For non-cross-language pipelines this should have only one entry. Cross-language pipelines will have two or more entries.
  final pulumi.Input<List<SdkHarnessContainerImage>?>?
  sdkHarnessContainerImages,

  /// Subnetwork to which VMs will be assigned, if desired. Expected to be of the form "regions/REGION/subnetworks/SUBNETWORK".
  final pulumi.Input<String?>? subnetwork,

  /// Settings passed through to Google Compute Engine workers when using the standard Dataflow task runner. Users should ignore this field.
  final pulumi.Input<TaskRunnerSettings?>? taskrunnerSettings,

  /// Sets the policy for determining when to turndown worker pool. Allowed values are: `TEARDOWN_ALWAYS`, `TEARDOWN_ON_SUCCESS`, and `TEARDOWN_NEVER`. `TEARDOWN_ALWAYS` means workers are always torn down regardless of whether the job succeeds. `TEARDOWN_ON_SUCCESS` means workers are torn down if the job succeeds. `TEARDOWN_NEVER` means the workers are never torn down. If the workers are not torn down by the service, they will continue to run and use Google Compute Engine VM resources in the user's project until they are explicitly terminated by the user. Because of this, Google recommends using the `TEARDOWN_ALWAYS` policy except for small, manually supervised test jobs. If unknown or unspecified, the service will attempt to choose a reasonable default.
  final pulumi.Input<WorkerPoolTeardownPolicy?>? teardownPolicy,

  /// Docker container image that executes the Cloud Dataflow worker harness, residing in Google Container Registry. Deprecated for the Fn API path. Use sdk_harness_container_images instead.
  required final pulumi.Input<String> workerHarnessContainerImage,

  /// Zone to run the worker pools in. If empty or unspecified, the service will attempt to choose a reasonable default.
  final pulumi.Input<String?>? zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoscalingSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AutoscalingSettings,
            Map<String, dynamic>
          >(autoscalingSettings, (value) => value.toMap()),
      'dataDisks':
          ?pulumi.Input.mapOptionalInputValue<
            List<Disk>,
            List<Map<String, dynamic>>
          >(
            dataDisks,
            (value) => pulumi.Input.encodeList<Disk, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'defaultPackageSet':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPoolDefaultPackageSet,
            String
          >(defaultPackageSet, (value) => value.wireValue),
      'diskSizeGb': ?diskSizeGb,
      'diskSourceImage': ?diskSourceImage,
      'diskType': ?diskType,
      'ipConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WorkerPoolIpConfiguration,
            String
          >(ipConfiguration, (value) => value.wireValue),
      'kind': ?kind,
      'machineType': ?machineType,
      'metadata': ?metadata,
      'network': ?network,
      'numThreadsPerWorker': ?numThreadsPerWorker,
      'numWorkers': ?numWorkers,
      'onHostMaintenance': ?onHostMaintenance,
      'packages':
          ?pulumi.Input.mapOptionalInputValue<
            List<Package>,
            List<Map<String, dynamic>>
          >(
            packages,
            (value) => pulumi.Input.encodeList<Package, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'poolArgs': ?poolArgs,
      'sdkHarnessContainerImages':
          ?pulumi.Input.mapOptionalInputValue<
            List<SdkHarnessContainerImage>,
            List<Map<String, dynamic>>
          >(
            sdkHarnessContainerImages,
            (value) =>
                pulumi.Input.encodeList<
                  SdkHarnessContainerImage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnetwork': ?subnetwork,
      'taskrunnerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            TaskRunnerSettings,
            Map<String, dynamic>
          >(taskrunnerSettings, (value) => value.toMap()),
      'teardownPolicy':
          ?pulumi.Input.mapOptionalInputValue<WorkerPoolTeardownPolicy, String>(
            teardownPolicy,
            (value) => value.wireValue,
          ),
      'workerHarnessContainerImage': workerHarnessContainerImage,
      'zone': ?zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoscalingSettings: pulumi.decodeOptionalObjectInput(
        map['autoscalingSettings'],
        AutoscalingSettings.fromMap,
      ),
      dataDisks: pulumi.decodeOptionalInput(
        map['dataDisks'],
        (value) => pulumi.decodeObjectList(value, Disk.fromMap),
      ),
      defaultPackageSet: pulumi.decodeEnumOptionalInput(
        map['defaultPackageSet'],
        WorkerPoolDefaultPackageSet.fromValue,
      ),
      diskSizeGb: pulumi.decodeOptionalInput(
        map['diskSizeGb'],
        pulumi.decodeInt,
      ),
      diskSourceImage: pulumi.decodeOptionalInput(
        map['diskSourceImage'],
        pulumi.decodeString,
      ),
      diskType: pulumi.decodeOptionalInput(
        map['diskType'],
        pulumi.decodeString,
      ),
      ipConfiguration: pulumi.decodeEnumOptionalInput(
        map['ipConfiguration'],
        WorkerPoolIpConfiguration.fromValue,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      machineType: pulumi.decodeOptionalInput(
        map['machineType'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalInput(
        map['metadata'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      numThreadsPerWorker: pulumi.decodeOptionalInput(
        map['numThreadsPerWorker'],
        pulumi.decodeInt,
      ),
      numWorkers: pulumi.decodeOptionalInput(
        map['numWorkers'],
        pulumi.decodeInt,
      ),
      onHostMaintenance: pulumi.decodeOptionalInput(
        map['onHostMaintenance'],
        pulumi.decodeString,
      ),
      packages: pulumi.decodeOptionalInput(
        map['packages'],
        (value) => pulumi.decodeObjectList(value, Package.fromMap),
      ),
      poolArgs: pulumi.decodeOptionalInput(
        map['poolArgs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      sdkHarnessContainerImages: pulumi.decodeOptionalInput(
        map['sdkHarnessContainerImages'],
        (value) =>
            pulumi.decodeObjectList(value, SdkHarnessContainerImage.fromMap),
      ),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
      taskrunnerSettings: pulumi.decodeOptionalObjectInput(
        map['taskrunnerSettings'],
        TaskRunnerSettings.fromMap,
      ),
      teardownPolicy: pulumi.decodeEnumOptionalInput(
        map['teardownPolicy'],
        WorkerPoolTeardownPolicy.fromValue,
      ),
      workerHarnessContainerImage: pulumi.decodeInput(
        map['workerHarnessContainerImage'],
        pulumi.decodeString,
      ),
      zone: pulumi.decodeOptionalInput(map['zone'], pulumi.decodeString),
    );
  }
}
