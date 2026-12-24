// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'attached_volume.dart';
import 'container_image.dart';
import 'node_address.dart';
import 'node_condition.dart';
import 'node_config_status.dart';
import 'node_daemon_endpoints.dart';
import 'node_features.dart';
import 'node_runtime_handler.dart';
import 'node_system_info.dart';

/// NodeStatus is information about the current status of a node.
class const NodeStatus({
  /// List of addresses reachable to the node. Queried from cloud provider, if available. More info: https://kubernetes.io/docs/reference/node/node-status/#addresses Note: This field is declared as mergeable, but the merge key is not sufficiently unique, which can cause data corruption when it is merged. Callers should instead use a full-replacement patch. See https://pr.k8s.io/79391 for an example. Consumers should assume that addresses can change during the lifetime of a Node. However, there are some exceptions where this may not be possible, such as Pods that inherit a Node's address in its own status or consumers of the downward API (status.hostIP).
  final pulumi.Input<List<NodeAddress>?>? addresses,

  /// Allocatable represents the resources of a node that are available for scheduling. Defaults to Capacity.
  final pulumi.Input<Map<String, String>?>? allocatable,

  /// Capacity represents the total resources of a node. More info: https://kubernetes.io/docs/reference/node/node-status/#capacity
  final pulumi.Input<Map<String, String>?>? capacity,

  /// Conditions is an array of current observed node conditions. More info: https://kubernetes.io/docs/reference/node/node-status/#condition
  final pulumi.Input<List<NodeCondition>?>? conditions,

  /// Status of the config assigned to the node via the dynamic Kubelet config feature.
  final pulumi.Input<NodeConfigStatus?>? config,

  /// Endpoints of daemons running on the Node.
  final pulumi.Input<NodeDaemonEndpoints?>? daemonEndpoints,

  /// DeclaredFeatures represents the features related to feature gates that are declared by the node.
  final pulumi.Input<List<String>?>? declaredFeatures,

  /// Features describes the set of features implemented by the CRI implementation.
  final pulumi.Input<NodeFeatures?>? features,

  /// List of container images on this node
  final pulumi.Input<List<ContainerImage>?>? images,

  /// Set of ids/uuids to uniquely identify the node. More info: https://kubernetes.io/docs/reference/node/node-status/#info
  final pulumi.Input<NodeSystemInfo?>? nodeInfo,

  /// NodePhase is the recently observed lifecycle phase of the node. More info: https://kubernetes.io/docs/concepts/nodes/node/#phase The field is never populated, and now is deprecated.
  final pulumi.Input<String?>? phase,

  /// The available runtime handlers.
  final pulumi.Input<List<NodeRuntimeHandler>?>? runtimeHandlers,

  /// List of volumes that are attached to the node.
  final pulumi.Input<List<AttachedVolume>?>? volumesAttached,

  /// List of attachable volumes in use (mounted) by the node.
  final pulumi.Input<List<String>?>? volumesInUse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addresses':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeAddress>,
            List<Map<String, dynamic>>
          >(
            addresses,
            (value) =>
                pulumi.Input.encodeList<NodeAddress, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'allocatable': ?allocatable,
      'capacity': ?capacity,
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<NodeCondition, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'config':
          ?pulumi.Input.mapOptionalInputValue<
            NodeConfigStatus,
            Map<String, dynamic>
          >(config, (value) => value.toMap()),
      'daemonEndpoints':
          ?pulumi.Input.mapOptionalInputValue<
            NodeDaemonEndpoints,
            Map<String, dynamic>
          >(daemonEndpoints, (value) => value.toMap()),
      'declaredFeatures': ?declaredFeatures,
      'features':
          ?pulumi.Input.mapOptionalInputValue<
            NodeFeatures,
            Map<String, dynamic>
          >(features, (value) => value.toMap()),
      'images':
          ?pulumi.Input.mapOptionalInputValue<
            List<ContainerImage>,
            List<Map<String, dynamic>>
          >(
            images,
            (value) =>
                pulumi.Input.encodeList<ContainerImage, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'nodeInfo':
          ?pulumi.Input.mapOptionalInputValue<
            NodeSystemInfo,
            Map<String, dynamic>
          >(nodeInfo, (value) => value.toMap()),
      'phase': ?phase,
      'runtimeHandlers':
          ?pulumi.Input.mapOptionalInputValue<
            List<NodeRuntimeHandler>,
            List<Map<String, dynamic>>
          >(
            runtimeHandlers,
            (value) =>
                pulumi.Input.encodeList<
                  NodeRuntimeHandler,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'volumesAttached':
          ?pulumi.Input.mapOptionalInputValue<
            List<AttachedVolume>,
            List<Map<String, dynamic>>
          >(
            volumesAttached,
            (value) =>
                pulumi.Input.encodeList<AttachedVolume, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'volumesInUse': ?volumesInUse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addresses: pulumi.decodeOptionalInput(
        map['addresses'],
        (value) => pulumi.decodeObjectList(value, NodeAddress.fromMap),
      ),
      allocatable: pulumi.decodeOptionalInput(
        map['allocatable'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, NodeCondition.fromMap),
      ),
      config: pulumi.decodeOptionalObjectInput(
        map['config'],
        NodeConfigStatus.fromMap,
      ),
      daemonEndpoints: pulumi.decodeOptionalObjectInput(
        map['daemonEndpoints'],
        NodeDaemonEndpoints.fromMap,
      ),
      declaredFeatures: pulumi.decodeOptionalInput(
        map['declaredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      features: pulumi.decodeOptionalObjectInput(
        map['features'],
        NodeFeatures.fromMap,
      ),
      images: pulumi.decodeOptionalInput(
        map['images'],
        (value) => pulumi.decodeObjectList(value, ContainerImage.fromMap),
      ),
      nodeInfo: pulumi.decodeOptionalObjectInput(
        map['nodeInfo'],
        NodeSystemInfo.fromMap,
      ),
      phase: pulumi.decodeOptionalInput(map['phase'], pulumi.decodeString),
      runtimeHandlers: pulumi.decodeOptionalInput(
        map['runtimeHandlers'],
        (value) => pulumi.decodeObjectList(value, NodeRuntimeHandler.fromMap),
      ),
      volumesAttached: pulumi.decodeOptionalInput(
        map['volumesAttached'],
        (value) => pulumi.decodeObjectList(value, AttachedVolume.fromMap),
      ),
      volumesInUse: pulumi.decodeOptionalInput(
        map['volumesInUse'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
