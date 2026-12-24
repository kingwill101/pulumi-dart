// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_node_type_application_ports.dart';
import 'cluster_node_type_ephemeral_ports.dart';

class const ClusterNodeType({
  /// A `applicationPorts` block as defined below.
  final pulumi.Input<ClusterNodeTypeApplicationPorts?>? applicationPorts,

  /// The capacity tags applied to the nodes in the node type, the cluster resource manager uses these tags to understand how much resource a node has.
  final pulumi.Input<Map<String, String>?>? capacities,

  /// The Port used for the Client Endpoint for this Node Type.
  required final pulumi.Input<int> clientEndpointPort,

  /// The Durability Level for this Node Type. Possible values include `Bronze`, `Gold` and `Silver`. Defaults to `Bronze`.
  final pulumi.Input<String?>? durabilityLevel,

  /// A `ephemeralPorts` block as defined below.
  final pulumi.Input<ClusterNodeTypeEphemeralPorts?>? ephemeralPorts,

  /// The Port used for the HTTP Endpoint for this Node Type.
  required final pulumi.Input<int> httpEndpointPort,

  /// The number of nodes for this Node Type.
  required final pulumi.Input<int> instanceCount,

  /// Is this the Primary Node Type?
  required final pulumi.Input<bool> isPrimary,

  /// Should this node type run only stateless services?
  final pulumi.Input<bool?>? isStateless,

  /// Does this node type span availability zones?
  final pulumi.Input<bool?>? multipleAvailabilityZones,

  /// The name of the Node Type.
  required final pulumi.Input<String> name,

  /// The placement tags applied to nodes in the node type, which can be used to indicate where certain services (workload) should run.
  final pulumi.Input<Map<String, String>?>? placementProperties,

  /// The Port used for the Reverse Proxy Endpoint for this Node Type. Changing this will upgrade the cluster.
  final pulumi.Input<int?>? reverseProxyEndpointPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationPorts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeTypeApplicationPorts,
            Map<String, dynamic>
          >(applicationPorts, (value) => value.toMap()),
      'capacities': ?capacities,
      'clientEndpointPort': clientEndpointPort,
      'durabilityLevel': ?durabilityLevel,
      'ephemeralPorts':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterNodeTypeEphemeralPorts,
            Map<String, dynamic>
          >(ephemeralPorts, (value) => value.toMap()),
      'httpEndpointPort': httpEndpointPort,
      'instanceCount': instanceCount,
      'isPrimary': isPrimary,
      'isStateless': ?isStateless,
      'multipleAvailabilityZones': ?multipleAvailabilityZones,
      'name': name,
      'placementProperties': ?placementProperties,
      'reverseProxyEndpointPort': ?reverseProxyEndpointPort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationPorts: pulumi.decodeOptionalObjectInput(
        map['applicationPorts'],
        ClusterNodeTypeApplicationPorts.fromMap,
      ),
      capacities: pulumi.decodeOptionalInput(
        map['capacities'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      clientEndpointPort: pulumi.decodeInput(
        map['clientEndpointPort'],
        pulumi.decodeInt,
      ),
      durabilityLevel: pulumi.decodeOptionalInput(
        map['durabilityLevel'],
        pulumi.decodeString,
      ),
      ephemeralPorts: pulumi.decodeOptionalObjectInput(
        map['ephemeralPorts'],
        ClusterNodeTypeEphemeralPorts.fromMap,
      ),
      httpEndpointPort: pulumi.decodeInput(
        map['httpEndpointPort'],
        pulumi.decodeInt,
      ),
      instanceCount: pulumi.decodeInput(map['instanceCount'], pulumi.decodeInt),
      isPrimary: pulumi.decodeInput(map['isPrimary'], pulumi.decodeBool),
      isStateless: pulumi.decodeOptionalInput(
        map['isStateless'],
        pulumi.decodeBool,
      ),
      multipleAvailabilityZones: pulumi.decodeOptionalInput(
        map['multipleAvailabilityZones'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      placementProperties: pulumi.decodeOptionalInput(
        map['placementProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      reverseProxyEndpointPort: pulumi.decodeOptionalInput(
        map['reverseProxyEndpointPort'],
        pulumi.decodeInt,
      ),
    );
  }
}
