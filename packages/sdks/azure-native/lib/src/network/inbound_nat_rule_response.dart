// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ipconfiguration_response.dart';
import 'sub_resource_response.dart';

/// Inbound NAT rule of the load balancer.
class const InboundNatRuleResponse({
  /// A reference to backendAddressPool resource.
  final pulumi.Input<SubResourceResponse?>? backendAddressPool,

  /// A reference to a private IP address defined on a network interface of a VM. Traffic sent to the frontend port of each of the frontend IP configurations is forwarded to the backend IP.
  required final pulumi.Input<NetworkInterfaceIPConfigurationResponse>
  backendIPConfiguration,

  /// The port used for the internal endpoint. Acceptable values range from 1 to 65535.
  final pulumi.Input<int?>? backendPort,

  /// Configures a virtual machine's endpoint for the floating IP capability required to configure a SQL AlwaysOn Availability Group. This setting is required when using the SQL AlwaysOn Availability Groups in SQL server. This setting can't be changed after you create the endpoint.
  final pulumi.Input<bool?>? enableFloatingIP,

  /// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination. This element is only used when the protocol is set to TCP.
  final pulumi.Input<bool?>? enableTcpReset,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// A reference to frontend IP addresses.
  final pulumi.Input<SubResourceResponse?>? frontendIPConfiguration,

  /// The port for the external endpoint. Port numbers for each rule must be unique within the Load Balancer. Acceptable values range from 1 to 65534.
  final pulumi.Input<int?>? frontendPort,

  /// The port range end for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeStart. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534.
  final pulumi.Input<int?>? frontendPortRangeEnd,

  /// The port range start for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeEnd. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534.
  final pulumi.Input<int?>? frontendPortRangeStart,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The timeout for the TCP idle connection. The value can be set between 4 and 30 minutes. The default value is 4 minutes. This element is only used when the protocol is set to TCP.
  final pulumi.Input<int?>? idleTimeoutInMinutes,

  /// The name of the resource that is unique within the set of inbound NAT rules used by the load balancer. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The reference to the transport protocol used by the load balancing rule.
  final pulumi.Input<String?>? protocol,

  /// The provisioning state of the inbound NAT rule resource.
  required final pulumi.Input<String> provisioningState,

  /// Type of the resource.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(backendAddressPool, (value) => value.toMap()),
      'backendIPConfiguration':
          pulumi.Input.mapInputValue<
            NetworkInterfaceIPConfigurationResponse,
            Map<String, dynamic>
          >(backendIPConfiguration, (value) => value.toMap()),
      'backendPort': ?backendPort,
      'enableFloatingIP': ?enableFloatingIP,
      'enableTcpReset': ?enableTcpReset,
      'etag': etag,
      'frontendIPConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            SubResourceResponse,
            Map<String, dynamic>
          >(frontendIPConfiguration, (value) => value.toMap()),
      'frontendPort': ?frontendPort,
      'frontendPortRangeEnd': ?frontendPortRangeEnd,
      'frontendPortRangeStart': ?frontendPortRangeStart,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'name': ?name,
      'protocol': ?protocol,
      'provisioningState': provisioningState,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddressPool: pulumi.decodeOptionalObjectInput(
        map['backendAddressPool'],
        SubResourceResponse.fromMap,
      ),
      backendIPConfiguration: pulumi.decodeObjectInput(
        map['backendIPConfiguration'],
        NetworkInterfaceIPConfigurationResponse.fromMap,
      ),
      backendPort: pulumi.decodeOptionalInput(
        map['backendPort'],
        pulumi.decodeInt,
      ),
      enableFloatingIP: pulumi.decodeOptionalInput(
        map['enableFloatingIP'],
        pulumi.decodeBool,
      ),
      enableTcpReset: pulumi.decodeOptionalInput(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      frontendIPConfiguration: pulumi.decodeOptionalObjectInput(
        map['frontendIPConfiguration'],
        SubResourceResponse.fromMap,
      ),
      frontendPort: pulumi.decodeOptionalInput(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      frontendPortRangeEnd: pulumi.decodeOptionalInput(
        map['frontendPortRangeEnd'],
        pulumi.decodeInt,
      ),
      frontendPortRangeStart: pulumi.decodeOptionalInput(
        map['frontendPortRangeStart'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
