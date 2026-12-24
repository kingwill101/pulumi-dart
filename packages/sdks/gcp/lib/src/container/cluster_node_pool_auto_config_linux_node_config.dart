// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_pool_auto_config_linux_node_config_node_kernel_module_loading.dart';

class const ClusterNodePoolAutoConfigLinuxNodeConfig({
  /// Possible cgroup modes that can be used.
  /// Accepted values are:
  /// * `CGROUP_MODE_UNSPECIFIED`: CGROUP_MODE_UNSPECIFIED is when unspecified cgroup configuration is used. The default for the GKE node OS image will be used.
  /// * `CGROUP_MODE_V1`: CGROUP_MODE_V1 specifies to use cgroupv1 for the cgroup configuration on the node image.
  /// * `CGROUP_MODE_V2`: CGROUP_MODE_V2 specifies to use cgroupv2 for the cgroup configuration on the node image.
  final pulumi.Input<String?>? cgroupMode,

  /// Settings for kernel module loading. Structure is documented below.
  final pulumi.Input<
    ClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading?
  >?
  nodeKernelModuleLoading,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cgroupMode': ?cgroupMode,
      'nodeKernelModuleLoading':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading,
            Map<String, dynamic>
          >(nodeKernelModuleLoading, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cgroupMode: pulumi.decodeOptionalInput(
        map['cgroupMode'],
        pulumi.decodeString,
      ),
      nodeKernelModuleLoading: pulumi.decodeOptionalObjectInput(
        map['nodeKernelModuleLoading'],
        ClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading.fromMap,
      ),
    );
  }
}
