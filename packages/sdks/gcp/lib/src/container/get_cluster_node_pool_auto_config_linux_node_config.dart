// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_cluster_node_pool_auto_config_linux_node_config_node_kernel_module_loading.dart';

class const GetClusterNodePoolAutoConfigLinuxNodeConfig({
  /// cgroupMode specifies the cgroup mode to be used on the node.
  required final pulumi.Input<String> cgroupMode,

  /// The settings for kernel module loading.
  required final pulumi.Input<
    List<GetClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading>
  >
  nodeKernelModuleLoadings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cgroupMode': cgroupMode,
      'nodeKernelModuleLoadings':
          pulumi.Input.mapInputValue<
            List<
              GetClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading
            >,
            List<Map<String, dynamic>>
          >(
            nodeKernelModuleLoadings,
            (value) =>
                pulumi.Input.encodeList<
                  GetClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cgroupMode: pulumi.decodeInput(map['cgroupMode'], pulumi.decodeString),
      nodeKernelModuleLoadings: pulumi.decodeInput(
        map['nodeKernelModuleLoadings'],
        (value) => pulumi.decodeObjectList(
          value,
          GetClusterNodePoolAutoConfigLinuxNodeConfigNodeKernelModuleLoading
              .fromMap,
        ),
      ),
    );
  }
}
