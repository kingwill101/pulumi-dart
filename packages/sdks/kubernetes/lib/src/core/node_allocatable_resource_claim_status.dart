// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_allocatable_mapped_resources.dart';
import 'node_allocatable_overhead_resources.dart';

/// NodeAllocatableResourceClaimStatus describes the status of node allocatable resources allocated via DRA.
class const NodeAllocatableResourceClaimStatus({
  /// Containers lists the names of all containers in this pod that reference the claim.
  final pulumi.Input<List<String>?>? containers,

  /// Mapping contains allocations through devices mapped in the device spec's `nodeAllocatableResources[...].mapping` field. This is used by kubelet for pod level and container-level cgroup enforcement.
  final pulumi.Input<List<NodeAllocatableMappedResources>?>? mapping,

  /// Overhead contains allocations through devices mapped in the device spec's `nodeAllocatableResources[...].overhead` field. This is used by kubelet for pod level and container-level cgroup enforcement.
  final pulumi.Input<List<NodeAllocatableOverheadResources>?>? overhead,

  /// ResourceClaimName is the resource claim referenced by the pod that resulted in this node allocatable resource allocation.
  required final pulumi.Input<String> resourceClaimName,

  /// Resources is a map of the node-allocatable resource name to the aggregate quantity allocated to the claim.
  final pulumi.Input<Map<String, String>?>? resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containers': ?containers,
      'mapping':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeAllocatableMappedResources>,
            List<Map<String, dynamic>>
          >(
            mapping,
            (value) =>
                pulumi.Input.encodeList<
                  NodeAllocatableMappedResources,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'overhead':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeAllocatableOverheadResources>,
            List<Map<String, dynamic>>
          >(
            overhead,
            (value) =>
                pulumi.Input.encodeList<
                  NodeAllocatableOverheadResources,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceClaimName': resourceClaimName,
      'resources': ?resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containers: pulumi.decodeOptionalInput(
        map['containers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mapping: pulumi.decodeOptionalInput(
        map['mapping'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeAllocatableMappedResources.fromMap,
        ),
      ),
      overhead: pulumi.decodeOptionalInput(
        map['overhead'],
        (value) => pulumi.decodeObjectList(
          value,
          NodeAllocatableOverheadResources.fromMap,
        ),
      ),
      resourceClaimName: pulumi.decodeInput(
        map['resourceClaimName'],
        pulumi.decodeString,
      ),
      resources: pulumi.decodeOptionalInput(
        map['resources'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
