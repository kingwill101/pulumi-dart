// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vmware_cluster_control_plane_node_auto_resize_config.dart';
import 'vmware_cluster_control_plane_node_vsphere_config.dart';

class const VMwareClusterControlPlaneNode({
  /// AutoResizeConfig provides auto resizing configurations.
  /// Structure is documented below.
  final pulumi.Input<VMwareClusterControlPlaneNodeAutoResizeConfig?>?
  autoResizeConfig,

  /// The number of CPUs for each admin cluster node that serve as control planes
  /// for this VMware User Cluster. (default: 4 CPUs)
  final pulumi.Input<int?>? cpus,

  /// The megabytes of memory for each admin cluster node that serves as a
  /// control plane for this VMware User Cluster (default: 8192 MB memory).
  final pulumi.Input<int?>? memory,

  /// The number of control plane nodes for this VMware User Cluster.
  /// (default: 1 replica).
  final pulumi.Input<int?>? replicas,

  /// (Output)
  /// Vsphere-specific config.
  /// Structure is documented below.
  final pulumi.Input<List<VMwareClusterControlPlaneNodeVsphereConfig>?>?
  vsphereConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoResizeConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VMwareClusterControlPlaneNodeAutoResizeConfig,
            Map<String, dynamic>
          >(autoResizeConfig, (value) => value.toMap()),
      'cpus': ?cpus,
      'memory': ?memory,
      'replicas': ?replicas,
      'vsphereConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<VMwareClusterControlPlaneNodeVsphereConfig>,
            List<Map<String, dynamic>>
          >(
            vsphereConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  VMwareClusterControlPlaneNodeVsphereConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoResizeConfig: pulumi.decodeOptionalObjectInput(
        map['autoResizeConfig'],
        VMwareClusterControlPlaneNodeAutoResizeConfig.fromMap,
      ),
      cpus: pulumi.decodeOptionalInput(map['cpus'], pulumi.decodeInt),
      memory: pulumi.decodeOptionalInput(map['memory'], pulumi.decodeInt),
      replicas: pulumi.decodeOptionalInput(map['replicas'], pulumi.decodeInt),
      vsphereConfigs: pulumi.decodeOptionalInput(
        map['vsphereConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          VMwareClusterControlPlaneNodeVsphereConfig.fromMap,
        ),
      ),
    );
  }
}
