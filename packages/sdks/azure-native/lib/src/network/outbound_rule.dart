// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource.dart';

/// Outbound rule of the load balancer.
class const OutboundRule({
  /// The number of outbound ports to be used for NAT.
  final pulumi.Input<int?>? allocatedOutboundPorts,

  /// A reference to a pool of DIPs. Outbound traffic is randomly load balanced across IPs in the backend IPs.
  required final pulumi.Input<SubResource> backendAddressPool,

  /// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination. This element is only used when the protocol is set to TCP.
  final pulumi.Input<bool?>? enableTcpReset,

  /// The Frontend IP addresses of the load balancer.
  required final pulumi.Input<List<SubResource>> frontendIPConfigurations,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The timeout for the TCP idle connection.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The name of the resource that is unique within the set of outbound rules used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The protocol for the outbound rule in load balancer.
  required final pulumi.Input<dynamic> protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedOutboundPorts': ?allocatedOutboundPorts,
      'backendAddressPool':
          pulumi.Input.mapInputValue<SubResource, Map<String, dynamic>>(
            backendAddressPool,
            (value) => value.toMap(),
          ),
      'enableTcpReset': ?enableTcpReset,
      'frontendIPConfigurations':
          pulumi.Input.mapInputValue<
            List<SubResource>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<SubResource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'name': ?name,
      'protocol': protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedOutboundPorts: pulumi.decodeOptionalInput(
        map['allocatedOutboundPorts'],
        pulumi.decodeInt,
      ),
      backendAddressPool: pulumi.decodeObjectInput(
        map['backendAddressPool'],
        SubResource.fromMap,
      ),
      enableTcpReset: pulumi.decodeOptionalInput(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      frontendIPConfigurations: pulumi.decodeInput(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubResource.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], (value) => value),
    );
  }
}
