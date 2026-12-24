// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../core/node_selector.dart';
import 'device_resource_k8s_io_v1alpha3.dart';
import 'resource_pool_resource_k8s_io_v1alpha3.dart';

/// ResourceSliceSpec contains the information published by the driver in one ResourceSlice.
class const ResourceSliceSpecResourceK8sIoV1alpha3({
  /// AllNodes indicates that all nodes have access to the resources in the pool.
  ///
  /// Exactly one of NodeName, NodeSelector and AllNodes must be set.
  final pulumi.Input<bool?>? allNodes,

  /// Devices lists some or all of the devices in this pool.
  ///
  /// Must not have more than 128 entries.
  final pulumi.Input<List<DeviceResourceK8sIoV1alpha3>?>? devices,

  /// Driver identifies the DRA driver providing the capacity information. A field selector can be used to list only ResourceSlice objects with a certain driver name.
  ///
  /// Must be a DNS subdomain and should end with a DNS domain owned by the vendor of the driver. This field is immutable.
  required final pulumi.Input<String> driver,

  /// NodeName identifies the node which provides the resources in this pool. A field selector can be used to list only ResourceSlice objects belonging to a certain node.
  ///
  /// This field can be used to limit access from nodes to ResourceSlices with the same node name. It also indicates to autoscalers that adding new nodes of the same type as some old node might also make new resources available.
  ///
  /// Exactly one of NodeName, NodeSelector and AllNodes must be set. This field is immutable.
  final pulumi.Input<String?>? nodeName,

  /// NodeSelector defines which nodes have access to the resources in the pool, when that pool is not limited to a single node.
  ///
  /// Must use exactly one term.
  ///
  /// Exactly one of NodeName, NodeSelector and AllNodes must be set.
  final pulumi.Input<NodeSelector?>? nodeSelector,

  /// Pool describes the pool that this ResourceSlice belongs to.
  required final pulumi.Input<ResourcePoolResourceK8sIoV1alpha3> pool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allNodes': ?allNodes,
      'devices':
          ?pulumi.Input.mapOptionalInputValue<
            List<DeviceResourceK8sIoV1alpha3>,
            List<Map<String, dynamic>>
          >(
            devices,
            (value) =>
                pulumi.Input.encodeList<
                  DeviceResourceK8sIoV1alpha3,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'driver': driver,
      'nodeName': ?nodeName,
      'nodeSelector':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSelector,
            Map<String, dynamic>
          >(nodeSelector, (value) => value.toMap()),
      'pool':
          pulumi.Input.mapInputValue<
            ResourcePoolResourceK8sIoV1alpha3,
            Map<String, dynamic>
          >(pool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allNodes: pulumi.decodeOptionalInput(map['allNodes'], pulumi.decodeBool),
      devices: pulumi.decodeOptionalInput(
        map['devices'],
        (value) =>
            pulumi.decodeObjectList(value, DeviceResourceK8sIoV1alpha3.fromMap),
      ),
      driver: pulumi.decodeInput(map['driver'], pulumi.decodeString),
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
      nodeSelector: pulumi.decodeOptionalObjectInput(
        map['nodeSelector'],
        NodeSelector.fromMap,
      ),
      pool: pulumi.decodeObjectInput(
        map['pool'],
        ResourcePoolResourceK8sIoV1alpha3.fromMap,
      ),
    );
  }
}
