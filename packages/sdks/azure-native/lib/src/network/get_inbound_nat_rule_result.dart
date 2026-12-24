// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_interface_ipconfiguration_response.dart';
import 'sub_resource_response.dart';

/// Result data returned by getInboundNatRule.
class const GetInboundNatRuleResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A reference to backendAddressPool resource.
  final SubResourceResponse? backendAddressPool,

  /// A reference to a private IP address defined on a network interface of a VM. Traffic sent to the frontend port of each of the frontend IP configurations is forwarded to the backend IP.
  final NetworkInterfaceIPConfigurationResponse? backendIPConfiguration,

  /// The port used for the internal endpoint. Acceptable values range from 1 to 65535.
  final int? backendPort,

  /// Configures a virtual machine's endpoint for the floating IP capability required to configure a SQL AlwaysOn Availability Group. This setting is required when using the SQL AlwaysOn Availability Groups in SQL server. This setting can't be changed after you create the endpoint.
  final bool? enableFloatingIP,

  /// Receive bidirectional TCP Reset on TCP flow idle timeout or unexpected connection termination. This element is only used when the protocol is set to TCP.
  final bool? enableTcpReset,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// A reference to frontend IP addresses.
  final SubResourceResponse? frontendIPConfiguration,

  /// The port for the external endpoint. Port numbers for each rule must be unique within the Load Balancer. Acceptable values range from 1 to 65534.
  final int? frontendPort,

  /// The port range end for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeStart. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534.
  final int? frontendPortRangeEnd,

  /// The port range start for the external endpoint. This property is used together with BackendAddressPool and FrontendPortRangeEnd. Individual inbound NAT rule port mappings will be created for each backend address from BackendAddressPool. Acceptable values range from 1 to 65534.
  final int? frontendPortRangeStart,

  /// Resource ID.
  final String? id,

  /// The timeout for the TCP idle connection. The value can be set between 4 and 30 minutes. The default value is 4 minutes. This element is only used when the protocol is set to TCP.
  final int? idleTimeoutInMinutes,

  /// The name of the resource that is unique within the set of inbound NAT rules used by the load balancer. This name can be used to access the resource.
  final String? name,

  /// The reference to the transport protocol used by the load balancing rule.
  final String? protocol,

  /// The provisioning state of the inbound NAT rule resource.
  final String? provisioningState,

  /// Type of the resource.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'backendAddressPool': ?backendAddressPool?.toMap(),
      'backendIPConfiguration': ?backendIPConfiguration?.toMap(),
      'backendPort': ?backendPort,
      'enableFloatingIP': ?enableFloatingIP,
      'enableTcpReset': ?enableTcpReset,
      'etag': ?etag,
      'frontendIPConfiguration': ?frontendIPConfiguration?.toMap(),
      'frontendPort': ?frontendPort,
      'frontendPortRangeEnd': ?frontendPortRangeEnd,
      'frontendPortRangeStart': ?frontendPortRangeStart,
      'id': ?id,
      'idleTimeoutInMinutes': ?idleTimeoutInMinutes,
      'name': ?name,
      'protocol': ?protocol,
      'provisioningState': ?provisioningState,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backendAddressPool: pulumi.decodeNullableObject(
        map['backendAddressPool'],
        SubResourceResponse.fromMap,
      ),
      backendIPConfiguration: pulumi.decodeNullableObject(
        map['backendIPConfiguration'],
        NetworkInterfaceIPConfigurationResponse.fromMap,
      ),
      backendPort: pulumi.decodeOptional(map['backendPort'], pulumi.decodeInt),
      enableFloatingIP: pulumi.decodeOptional(
        map['enableFloatingIP'],
        pulumi.decodeBool,
      ),
      enableTcpReset: pulumi.decodeOptional(
        map['enableTcpReset'],
        pulumi.decodeBool,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      frontendIPConfiguration: pulumi.decodeNullableObject(
        map['frontendIPConfiguration'],
        SubResourceResponse.fromMap,
      ),
      frontendPort: pulumi.decodeOptional(
        map['frontendPort'],
        pulumi.decodeInt,
      ),
      frontendPortRangeEnd: pulumi.decodeOptional(
        map['frontendPortRangeEnd'],
        pulumi.decodeInt,
      ),
      frontendPortRangeStart: pulumi.decodeOptional(
        map['frontendPortRangeStart'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      idleTimeoutInMinutes: pulumi.decodeOptional(
        map['idleTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      protocol: pulumi.decodeOptional(map['protocol'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
