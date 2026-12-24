// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_cluster_config_preemptible_worker_config_disk_config.dart';
import 'cluster_cluster_config_preemptible_worker_config_instance_flexibility_policy.dart';

class const ClusterClusterConfigPreemptibleWorkerConfig({
  /// Disk Config
  final pulumi.Input<ClusterClusterConfigPreemptibleWorkerConfigDiskConfig?>?
  diskConfig,

  /// Instance flexibility Policy allowing a mixture of VM shapes and provisioning models.
  final pulumi.Input<
    ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicy?
  >?
  instanceFlexibilityPolicy,

  /// List of preemptible instance names which have been assigned
  /// to the cluster.
  final pulumi.Input<List<String>?>? instanceNames,

  /// Specifies the number of preemptible nodes to create.
  /// Defaults to 0.
  final pulumi.Input<int?>? numInstances,

  /// Specifies the preemptibility of the secondary workers. The default value is `PREEMPTIBLE`
  /// Accepted values are:
  /// * PREEMPTIBILITY_UNSPECIFIED
  /// * NON_PREEMPTIBLE
  /// * PREEMPTIBLE
  final pulumi.Input<String?>? preemptibility,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'diskConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigPreemptibleWorkerConfigDiskConfig,
            Map<String, dynamic>
          >(diskConfig, (value) => value.toMap()),
      'instanceFlexibilityPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicy,
            Map<String, dynamic>
          >(instanceFlexibilityPolicy, (value) => value.toMap()),
      'instanceNames': ?instanceNames,
      'numInstances': ?numInstances,
      'preemptibility': ?preemptibility,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      diskConfig: pulumi.decodeOptionalObjectInput(
        map['diskConfig'],
        ClusterClusterConfigPreemptibleWorkerConfigDiskConfig.fromMap,
      ),
      instanceFlexibilityPolicy: pulumi.decodeOptionalObjectInput(
        map['instanceFlexibilityPolicy'],
        ClusterClusterConfigPreemptibleWorkerConfigInstanceFlexibilityPolicy
            .fromMap,
      ),
      instanceNames: pulumi.decodeOptionalInput(
        map['instanceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      numInstances: pulumi.decodeOptionalInput(
        map['numInstances'],
        pulumi.decodeInt,
      ),
      preemptibility: pulumi.decodeOptionalInput(
        map['preemptibility'],
        pulumi.decodeString,
      ),
    );
  }
}
