// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'volume_node_resources_patch_storage_k8s_io_v1beta1.dart';

/// CSINodeDriver holds information about the specification of one CSI driver installed on a node
class const CSINodeDriverPatchStorageK8sIoV1beta1({
  /// allocatable represents the volume resources of a node that are available for scheduling.
  final pulumi.Input<VolumeNodeResourcesPatchStorageK8sIoV1beta1?>? allocatable,

  /// This is the name of the CSI driver that this object refers to. This MUST be the same name returned by the CSI GetPluginName() call for that driver.
  final pulumi.Input<String?>? name,

  /// nodeID of the node from the driver point of view. This field enables Kubernetes to communicate with storage systems that do not share the same nomenclature for nodes. For example, Kubernetes may refer to a given node as "node1", but the storage system may refer to the same node as "nodeA". When Kubernetes issues a command to the storage system to attach a volume to a specific node, it can use this field to refer to the node name using the ID that the storage system will understand, e.g. "nodeA" instead of "node1". This field is required.
  final pulumi.Input<String?>? nodeID,

  /// topologyKeys is the list of keys supported by the driver. When a driver is initialized on a cluster, it provides a set of topology keys that it understands (e.g. "company.com/zone", "company.com/region"). When a driver is initialized on a node, it provides the same topology keys along with values. Kubelet will expose these topology keys as labels on its own node object. When Kubernetes does topology aware provisioning, it can use this list to determine which labels it should retrieve from the node object and pass back to the driver. It is possible for different nodes to use different topology keys. This can be empty if driver does not support topology.
  final pulumi.Input<List<String>?>? topologyKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatable':
          ?pulumi.Input.mapOptionalInputValue<
            VolumeNodeResourcesPatchStorageK8sIoV1beta1,
            Map<String, dynamic>
          >(allocatable, (value) => value.toMap()),
      'name': ?name,
      'nodeID': ?nodeID,
      'topologyKeys': ?topologyKeys,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatable: pulumi.decodeOptionalObjectInput(
        map['allocatable'],
        VolumeNodeResourcesPatchStorageK8sIoV1beta1.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nodeID: pulumi.decodeOptionalInput(map['nodeID'], pulumi.decodeString),
      topologyKeys: pulumi.decodeOptionalInput(
        map['topologyKeys'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
