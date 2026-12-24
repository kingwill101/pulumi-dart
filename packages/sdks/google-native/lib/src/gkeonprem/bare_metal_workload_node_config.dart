// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_workload_node_config_container_runtime.dart';

/// Specifies the workload node configurations.
class const BareMetalWorkloadNodeConfig({
  /// Specifies which container runtime will be used.
  final pulumi.Input<BareMetalWorkloadNodeConfigContainerRuntime?>?
  containerRuntime,

  /// The maximum number of pods a node can run. The size of the CIDR range assigned to the node will be derived from this parameter.
  final pulumi.Input<String?>? maxPodsPerNode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerRuntime':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalWorkloadNodeConfigContainerRuntime,
            String
          >(containerRuntime, (value) => value.wireValue),
      'maxPodsPerNode': ?maxPodsPerNode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerRuntime: pulumi.decodeEnumOptionalInput(
        map['containerRuntime'],
        BareMetalWorkloadNodeConfigContainerRuntime.fromValue,
      ),
      maxPodsPerNode: pulumi.decodeOptionalInput(
        map['maxPodsPerNode'],
        pulumi.decodeString,
      ),
    );
  }
}
