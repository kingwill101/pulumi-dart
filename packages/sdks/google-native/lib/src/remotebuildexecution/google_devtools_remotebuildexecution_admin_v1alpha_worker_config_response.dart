// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_devtools_remotebuildexecution_admin_v1alpha_accelerator_config_response.dart';

/// Defines the configuration to be used for creating workers in the worker pool.
class const GoogleDevtoolsRemotebuildexecutionAdminV1alphaWorkerConfigResponse({
  /// The accelerator card attached to each VM.
  required final pulumi.Input<
    GoogleDevtoolsRemotebuildexecutionAdminV1alphaAcceleratorConfigResponse
  >
  accelerator,

  /// Size of the disk attached to the worker, in GB. See https://cloud.google.com/compute/docs/disks/
  required final pulumi.Input<String> diskSizeGb,

  /// Disk Type to use for the worker. See [Storage options](https://cloud.google.com/compute/docs/disks/#introduction). Currently only `pd-standard` and `pd-ssd` are supported.
  required final pulumi.Input<String> diskType,

  /// Labels associated with the workers. Label keys and values can be no longer than 63 characters, can only contain lowercase letters, numeric characters, underscores and dashes. International letters are permitted. Label keys must start with a letter. Label values are optional. There can not be more than 64 labels per resource.
  required final pulumi.Input<Map<String, String>> labels,

  /// Machine type of the worker, such as `e2-standard-2`. See https://cloud.google.com/compute/docs/machine-types for a list of supported machine types. Note that `f1-micro` and `g1-small` are not yet supported.
  required final pulumi.Input<String> machineType,

  /// The maximum number of actions a worker can execute concurrently.
  required final pulumi.Input<String> maxConcurrentActions,

  /// Minimum CPU platform to use when creating the worker. See [CPU Platforms](https://cloud.google.com/compute/docs/cpu-platforms).
  required final pulumi.Input<String> minCpuPlatform,

  /// Determines the type of network access granted to workers. Possible values: - "public": Workers can connect to the public internet. - "private": Workers can only connect to Google APIs and services. - "restricted-private": Workers can only connect to Google APIs that are reachable through `restricted.googleapis.com` (`199.36.153.4/30`).
  required final pulumi.Input<String> networkAccess,

  /// Determines whether the worker is reserved (equivalent to a Compute Engine on-demand VM and therefore won't be preempted). See [Preemptible VMs](https://cloud.google.com/preemptible-vms/) for more details.
  required final pulumi.Input<bool> reserved,

  /// The node type name to be used for sole-tenant nodes.
  required final pulumi.Input<String> soleTenantNodeType,

  /// The name of the image used by each VM.
  required final pulumi.Input<String> vmImage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accelerator':
          pulumi.Input.mapInputValue<
            GoogleDevtoolsRemotebuildexecutionAdminV1alphaAcceleratorConfigResponse,
            Map<String, dynamic>
          >(accelerator, (value) => value.toMap()),
      'diskSizeGb': diskSizeGb,
      'diskType': diskType,
      'labels': labels,
      'machineType': machineType,
      'maxConcurrentActions': maxConcurrentActions,
      'minCpuPlatform': minCpuPlatform,
      'networkAccess': networkAccess,
      'reserved': reserved,
      'soleTenantNodeType': soleTenantNodeType,
      'vmImage': vmImage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accelerator: pulumi.decodeObjectInput(
        map['accelerator'],
        GoogleDevtoolsRemotebuildexecutionAdminV1alphaAcceleratorConfigResponse
            .fromMap,
      ),
      diskSizeGb: pulumi.decodeInput(map['diskSizeGb'], pulumi.decodeString),
      diskType: pulumi.decodeInput(map['diskType'], pulumi.decodeString),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      maxConcurrentActions: pulumi.decodeInput(
        map['maxConcurrentActions'],
        pulumi.decodeString,
      ),
      minCpuPlatform: pulumi.decodeInput(
        map['minCpuPlatform'],
        pulumi.decodeString,
      ),
      networkAccess: pulumi.decodeInput(
        map['networkAccess'],
        pulumi.decodeString,
      ),
      reserved: pulumi.decodeInput(map['reserved'], pulumi.decodeBool),
      soleTenantNodeType: pulumi.decodeInput(
        map['soleTenantNodeType'],
        pulumi.decodeString,
      ),
      vmImage: pulumi.decodeInput(map['vmImage'], pulumi.decodeString),
    );
  }
}
