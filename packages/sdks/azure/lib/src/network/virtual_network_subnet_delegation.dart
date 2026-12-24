// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_network_subnet_delegation_service_delegation.dart';

class const VirtualNetworkSubnetDelegation({
  /// A name for this delegation.
  required final pulumi.Input<String> name,

  /// A `serviceDelegation` block as defined below.
  required final pulumi.Input<VirtualNetworkSubnetDelegationServiceDelegation>
  serviceDelegation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'serviceDelegation':
          pulumi.Input.mapInputValue<
            VirtualNetworkSubnetDelegationServiceDelegation,
            Map<String, dynamic>
          >(serviceDelegation, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceDelegation: pulumi.decodeObjectInput(
        map['serviceDelegation'],
        VirtualNetworkSubnetDelegationServiceDelegation.fromMap,
      ),
    );
  }
}
