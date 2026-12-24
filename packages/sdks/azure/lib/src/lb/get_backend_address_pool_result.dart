// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_backend_address_pool_backend_address.dart';
import 'get_backend_address_pool_backend_ip_configuration.dart';

/// Result data returned by getBackendAddressPool.
class const GetBackendAddressPoolResult({
  /// A list of `backendAddress` block as defined below.
  final List<GetBackendAddressPoolBackendAddress>? backendAddresses,

  /// A list of references to IP addresses defined in network interfaces.
  final List<GetBackendAddressPoolBackendIpConfiguration>?
  backendIpConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// A list of the Load Balancing Inbound NAT Rules associated with this Backend Address Pool.
  final List<String>? inboundNatRules,

  /// A list of the Load Balancing Rules associated with this Backend Address Pool.
  final List<String>? loadBalancingRules,
  final String? loadbalancerId,

  /// The name of the Backend Address.
  final String? name,

  /// A list of the Load Balancing Outbound Rules associated with this Backend Address Pool.
  final List<String>? outboundRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backendAddresses': ?switch (backendAddresses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendAddressPoolBackendAddress,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'backendIpConfigurations': ?switch (backendIpConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetBackendAddressPoolBackendIpConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'inboundNatRules': ?inboundNatRules,
      'loadBalancingRules': ?loadBalancingRules,
      'loadbalancerId': ?loadbalancerId,
      'name': ?name,
      'outboundRules': ?outboundRules,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      backendAddresses: pulumi.decodeOptional(
        map['backendAddresses'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendAddressPoolBackendAddress.fromMap,
        ),
      ),
      backendIpConfigurations: pulumi.decodeOptional(
        map['backendIpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetBackendAddressPoolBackendIpConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      inboundNatRules: pulumi.decodeOptional(
        map['inboundNatRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadBalancingRules: pulumi.decodeOptional(
        map['loadBalancingRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      loadbalancerId: pulumi.decodeOptional(
        map['loadbalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outboundRules: pulumi.decodeOptional(
        map['outboundRules'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
