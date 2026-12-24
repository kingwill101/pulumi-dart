// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_endpoint_response_tpu_v1alpha1.dart';
import 'scheduling_config_response_tpu_v1alpha1.dart';
import 'symptom_response_tpu_v1alpha1.dart';

/// Result data returned by getNode.
class const GetNodeTpuV1alpha1Result({
  /// The type of hardware accelerators associated with this node.
  final String? acceleratorType,

  /// The API version that created this Node.
  final String? apiVersion,

  /// The CIDR block that the TPU node will use when selecting an IP address. This CIDR block must be a /29 block; the Compute Engine networks API forbids a smaller block, and using a larger block would be wasteful (a node can only consume one IP address). Errors will occur if the CIDR block has already been used for a currently existing TPU node, the CIDR block conflicts with any subnetworks in the user's provided network, or the provided network is peered with another network that is using that CIDR block.
  final String? cidrBlock,

  /// The time when the node was created.
  final String? createTime,

  /// The user-supplied description of the TPU. Maximum of 512 characters.
  final String? description,

  /// The health status of the TPU node.
  final String? health,

  /// If this field is populated, it contains a description of why the TPU Node is unhealthy.
  final String? healthDescription,

  /// DEPRECATED! Use network_endpoints instead. The network address for the TPU Node as visible to Compute Engine instances.
  final String? ipAddress,

  /// Resource labels to represent user-provided metadata.
  final Map<String, String>? labels,

  /// Immutable. The name of the TPU
  final String? name,

  /// The name of a network they wish to peer the TPU node to. It must be a preexisting Compute Engine network inside of the project on which this API has been activated. If none is provided, "default" will be used.
  final String? network,

  /// The network endpoints where TPU workers can be accessed and sent work. It is recommended that Tensorflow clients of the node reach out to the 0th entry in this map first.
  final List<NetworkEndpointResponseTpuV1alpha1>? networkEndpoints,

  /// DEPRECATED! Use network_endpoints instead. The network port for the TPU Node as visible to Compute Engine instances.
  final String? port,

  /// The scheduling options for this node.
  final SchedulingConfigResponseTpuV1alpha1? schedulingConfig,

  /// The service account used to run the tensor flow services within the node. To share resources, including Google Cloud Storage data, with the Tensorflow job running in the Node, this account must have permissions to that data.
  final String? serviceAccount,

  /// The current state for the TPU Node.
  final String? state,

  /// The Symptoms that have occurred to the TPU Node.
  final List<SymptomResponseTpuV1alpha1>? symptoms,

  /// The version of Tensorflow running in the Node.
  final String? tensorflowVersion,

  /// Whether the VPC peering for the node is set up through Service Networking API. The VPC Peering should be set up before provisioning the node. If this field is set, cidr_block field should not be specified. If the network, that you want to peer the TPU Node to, is Shared VPC networks, the node must be created with this this field enabled.
  final bool? useServiceNetworking,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acceleratorType': ?acceleratorType,
      'apiVersion': ?apiVersion,
      'cidrBlock': ?cidrBlock,
      'createTime': ?createTime,
      'description': ?description,
      'health': ?health,
      'healthDescription': ?healthDescription,
      'ipAddress': ?ipAddress,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'networkEndpoints': ?switch (networkEndpoints) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            NetworkEndpointResponseTpuV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'port': ?port,
      'schedulingConfig': ?schedulingConfig?.toMap(),
      'serviceAccount': ?serviceAccount,
      'state': ?state,
      'symptoms': ?switch (symptoms) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SymptomResponseTpuV1alpha1,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'tensorflowVersion': ?tensorflowVersion,
      'useServiceNetworking': ?useServiceNetworking,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acceleratorType: pulumi.decodeOptional(
        map['acceleratorType'],
        pulumi.decodeString,
      ),
      apiVersion: pulumi.decodeOptional(map['apiVersion'], pulumi.decodeString),
      cidrBlock: pulumi.decodeOptional(map['cidrBlock'], pulumi.decodeString),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      health: pulumi.decodeOptional(map['health'], pulumi.decodeString),
      healthDescription: pulumi.decodeOptional(
        map['healthDescription'],
        pulumi.decodeString,
      ),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      networkEndpoints: pulumi.decodeOptional(
        map['networkEndpoints'],
        (value) => pulumi.decodeObjectList(
          value,
          NetworkEndpointResponseTpuV1alpha1.fromMap,
        ),
      ),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeString),
      schedulingConfig: pulumi.decodeNullableObject(
        map['schedulingConfig'],
        SchedulingConfigResponseTpuV1alpha1.fromMap,
      ),
      serviceAccount: pulumi.decodeOptional(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      symptoms: pulumi.decodeOptional(
        map['symptoms'],
        (value) =>
            pulumi.decodeObjectList(value, SymptomResponseTpuV1alpha1.fromMap),
      ),
      tensorflowVersion: pulumi.decodeOptional(
        map['tensorflowVersion'],
        pulumi.decodeString,
      ),
      useServiceNetworking: pulumi.decodeOptional(
        map['useServiceNetworking'],
        pulumi.decodeBool,
      ),
    );
  }
}
