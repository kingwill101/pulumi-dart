// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_orchestrator_slurm_login_nodes_boot_disk.dart';
import 'cluster_orchestrator_slurm_login_nodes_instance.dart';
import 'cluster_orchestrator_slurm_login_nodes_storage_config.dart';

class const ClusterOrchestratorSlurmLoginNodes({
  /// A [Persistent disk](https://cloud.google.com/compute/docs/disks) used as the
  /// boot disk for a Compute Engine VM instance.
  /// Structure is documented below.
  final pulumi.Input<ClusterOrchestratorSlurmLoginNodesBootDisk?>? bootDisk,

  /// Number of login node instances to create.
  required final pulumi.Input<String> count,

  /// Whether [OS Login](https://cloud.google.com/compute/docs/oslogin) should be
  /// enabled on login node instances.
  final pulumi.Input<bool?>? enableOsLogin,

  /// Whether login node instances should be assigned [external IP
  /// addresses](https://cloud.google.com/compute/docs/ip-addresses#externaladdresses).
  final pulumi.Input<bool?>? enablePublicIps,

  /// (Output)
  /// Information about the login node instances that were created in Compute
  /// Engine.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterOrchestratorSlurmLoginNodesInstance>?>?
  instances,

  /// [Labels](https://cloud.google.com/compute/docs/labeling-resources) that
  /// should be applied to each login node instance.
  final pulumi.Input<Map<String, String>?>? labels,

  /// Name of the Compute Engine [machine
  /// type](https://cloud.google.com/compute/docs/machine-resource) to use for
  /// login nodes, e.g. `n2-standard-2`.
  required final pulumi.Input<String> machineType,

  /// (Optional, Beta)
  /// A list of network tags to attach to the VM instances.
  /// A maximum of 64 network tags are allowed.
  final pulumi.Input<List<String>?>? networkTags,

  /// [Startup
  /// script](https://cloud.google.com/compute/docs/instances/startup-scripts/linux)
  /// to be run on each login node instance. Max 256KB.
  /// The script must complete within the system-defined default timeout of 5
  /// minutes. For tasks that require more time, consider running them in the
  /// background using methods such as `&` or `nohup`.
  final pulumi.Input<String?>? startupScript,

  /// How storage resources should be mounted on each login
  /// node.
  /// Structure is documented below.
  final pulumi.Input<List<ClusterOrchestratorSlurmLoginNodesStorageConfig>?>?
  storageConfigs,

  /// Name of the zone in which login nodes should run, e.g., `us-central1-a`.
  /// Must be in the same region as the cluster, and must match the zone of any
  /// other resources specified in the cluster.
  required final pulumi.Input<String> zone,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bootDisk':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterOrchestratorSlurmLoginNodesBootDisk,
            Map<String, dynamic>
          >(bootDisk, (value) => value.toMap()),
      'count': count,
      'enableOsLogin': ?enableOsLogin,
      'enablePublicIps': ?enablePublicIps,
      'instances':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterOrchestratorSlurmLoginNodesInstance>,
            List<Map<String, dynamic>>
          >(
            instances,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterOrchestratorSlurmLoginNodesInstance,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'labels': ?labels,
      'machineType': machineType,
      'networkTags': ?networkTags,
      'startupScript': ?startupScript,
      'storageConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClusterOrchestratorSlurmLoginNodesStorageConfig>,
            List<Map<String, dynamic>>
          >(
            storageConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ClusterOrchestratorSlurmLoginNodesStorageConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zone': zone,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bootDisk: pulumi.decodeOptionalObjectInput(
        map['bootDisk'],
        ClusterOrchestratorSlurmLoginNodesBootDisk.fromMap,
      ),
      count: pulumi.decodeInput(map['count'], pulumi.decodeString),
      enableOsLogin: pulumi.decodeOptionalInput(
        map['enableOsLogin'],
        pulumi.decodeBool,
      ),
      enablePublicIps: pulumi.decodeOptionalInput(
        map['enablePublicIps'],
        pulumi.decodeBool,
      ),
      instances: pulumi.decodeOptionalInput(
        map['instances'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterOrchestratorSlurmLoginNodesInstance.fromMap,
        ),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      machineType: pulumi.decodeInput(map['machineType'], pulumi.decodeString),
      networkTags: pulumi.decodeOptionalInput(
        map['networkTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      startupScript: pulumi.decodeOptionalInput(
        map['startupScript'],
        pulumi.decodeString,
      ),
      storageConfigs: pulumi.decodeOptionalInput(
        map['storageConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ClusterOrchestratorSlurmLoginNodesStorageConfig.fromMap,
        ),
      ),
      zone: pulumi.decodeInput(map['zone'], pulumi.decodeString),
    );
  }
}
