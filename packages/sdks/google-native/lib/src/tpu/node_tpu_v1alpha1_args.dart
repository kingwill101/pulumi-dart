// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_health_tpu_v1alpha1.dart';
import 'scheduling_config_tpu_v1alpha1.dart';

/// {@template pulumi_tpu_v1alpha1_node_tpu_v1alpha1_args_doc}
/// The set of arguments for Node.
/// {@endtemplate}
/// {@macro pulumi_tpu_v1alpha1_node_tpu_v1alpha1_args_doc}
class const NodeTpuV1alpha1Args({
  /// The type of hardware accelerators associated with this node.
  required final pulumi.Input<String> acceleratorType,

  /// The CIDR block that the TPU node will use when selecting an IP address. This CIDR block must be a /29 block; the Compute Engine networks API forbids a smaller block, and using a larger block would be wasteful (a node can only consume one IP address). Errors will occur if the CIDR block has already been used for a currently existing TPU node, the CIDR block conflicts with any subnetworks in the user's provided network, or the provided network is peered with another network that is using that CIDR block.
  final pulumi.Input<String?>? cidrBlock,

  /// The user-supplied description of the TPU. Maximum of 512 characters.
  final pulumi.Input<String?>? description,

  /// The health status of the TPU node.
  final pulumi.Input<NodeHealthTpuV1alpha1?>? health,

  /// Resource labels to represent user-provided metadata.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// The name of a network they wish to peer the TPU node to. It must be a preexisting Compute Engine network inside of the project on which this API has been activated. If none is provided, "default" will be used.
  final pulumi.Input<String?>? network,

  /// The unqualified resource name.
  final pulumi.Input<String?>? nodeId,
  final pulumi.Input<String?>? project,

  /// Idempotent request UUID.
  final pulumi.Input<String?>? requestId,

  /// The scheduling options for this node.
  final pulumi.Input<SchedulingConfigTpuV1alpha1?>? schedulingConfig,

  /// The version of Tensorflow running in the Node.
  required final pulumi.Input<String> tensorflowVersion,

  /// Whether the VPC peering for the node is set up through Service Networking API. The VPC Peering should be set up before provisioning the node. If this field is set, cidr_block field should not be specified. If the network, that you want to peer the TPU Node to, is Shared VPC networks, the node must be created with this this field enabled.
  final pulumi.Input<bool?>? useServiceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': acceleratorType,
      'cidrBlock': ?cidrBlock,
      'description': ?description,
      'health':
          ?pulumi.Input.mapOptionalInputValue<NodeHealthTpuV1alpha1, String>(
            health,
            (value) => value.wireValue,
          ),
      'labels': ?labels,
      'location': ?location,
      'network': ?network,
      'nodeId': ?nodeId,
      'project': ?project,
      'requestId': ?requestId,
      'schedulingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SchedulingConfigTpuV1alpha1,
            Map<String, dynamic>
          >(schedulingConfig, (value) => value.toMap()),
      'tensorflowVersion': tensorflowVersion,
      'useServiceNetworking': ?useServiceNetworking,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeInput(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      cidrBlock: pulumi.decodeOptionalInput(
        map['cidrBlock'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeEnumOptionalInput(
        map['health'],
        NodeHealthTpuV1alpha1.fromValue,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      network: pulumi.decodeOptionalInput(map['network'], pulumi.decodeString),
      nodeId: pulumi.decodeOptionalInput(map['nodeId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      requestId: pulumi.decodeOptionalInput(
        map['requestId'],
        pulumi.decodeString,
      ),
      schedulingConfig: pulumi.decodeOptionalObjectInput(
        map['schedulingConfig'],
        SchedulingConfigTpuV1alpha1.fromMap,
      ),
      tensorflowVersion: pulumi.decodeInput(
        map['tensorflowVersion'],
        pulumi.decodeString,
      ),
      useServiceNetworking: pulumi.decodeOptionalInput(
        map['useServiceNetworking'],
        pulumi.decodeBool,
      ),
    );
  }
}
