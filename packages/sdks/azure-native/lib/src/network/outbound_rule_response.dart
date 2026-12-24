// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sub_resource_response.dart';

/// Outbound rule of the load balancer.
class const OutboundRuleResponse({
  /// The number of outbound ports to be used for NAT.
  final pulumi.Input<int?>? allocatedOutboundPorts,

  /// A reference to a pool of DIPs. Outbound traffic is randomly load balanced across IPs in the backend IPs.
  required final pulumi.Input<SubResourceResponse> backendAddressPool,

  /// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination. This element is only used when the protocol is set to TCP.
  final pulumi.Input<bool?>? enableTcpReset,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// The Frontend IP addresses of the load balancer.
  required final pulumi.Input<List<SubResourceResponse>>
  frontendIPConfigurations,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The timeout for the TCP idle connection.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The name of the resource that is unique within the set of outbound rules used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The protocol for the outbound rule in load balancer.
  required final pulumi.Input<String> protocol,

  /// The provisioning state of the outbound rule resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedOutboundPorts': ?allocatedOutboundPorts,
      'backendAddressPool':
          pulumi.Input.mapInputValue<SubResourceResponse, Map<String, dynamic>>(
            backendAddressPool,
            (value) => value.toMap(),
          ),
      'enableTcpReset': ?enableTcpReset,
      'etag': etag,
      'frontendIPConfigurations':
          pulumi.Input.mapInputValue<
            List<SubResourceResponse>,
            List<Map<String, dynamic>>
          >(
            frontendIPConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  SubResourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'name': ?name,
      'protocol': protocol,
      'provisioningState': provisioningState,
      'type': type,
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
        SubResourceResponse.fromMap,
      ),
      enableTcpReset: pulumi.decodeOptionalInput(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      frontendIPConfigurations: pulumi.decodeInput(
        map['frontendIPConfigurations'],
        (value) => pulumi.decodeObjectList(value, SubResourceResponse.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
