// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'routing_configuration.dart';

/// P2SConnectionConfiguration Resource.
class const P2SConnectionConfiguration({
  /// Flag indicating whether the enable internet security flag is turned on for the P2S Connections or not.
  final pulumi.Input<bool?>? enableInternetSecurity,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The Routing Configuration indicating the associated and propagated route tables on this connection.
  final pulumi.Input<RoutingConfiguration?>? routingConfiguration,

  /// The reference to the address space resource which represents Address space for P2S VpnClient.
  final pulumi.Input<AddressSpace?>? vpnClientAddressPool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enableInternetSecurity': ?enableInternetSecurity,
      'id': ?id,
      'name': ?name,
      'routingConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            RoutingConfiguration,
            Map<String, dynamic>
          >(routingConfiguration, (value) => value.toMap()),
      'vpnClientAddressPool':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(vpnClientAddressPool, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enableInternetSecurity: pulumi.decodeOptionalInput(
        map['enableInternetSecurity'],
        pulumi.decodeBool,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      routingConfiguration: pulumi.decodeOptionalObjectInput(
        map['routingConfiguration'],
        RoutingConfiguration.fromMap,
      ),
      vpnClientAddressPool: pulumi.decodeOptionalObjectInput(
        map['vpnClientAddressPool'],
        AddressSpace.fromMap,
      ),
    );
  }
}
