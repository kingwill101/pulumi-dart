// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'address_space.dart';
import 'bgp_settings.dart';

/// {@template pulumi_network_local_network_gateway_args_doc}
/// The set of arguments for LocalNetworkGateway.
/// {@endtemplate}
/// {@macro pulumi_network_local_network_gateway_args_doc}
class const LocalNetworkGatewayArgs({
  /// Local network gateway's BGP speaker settings.
  final pulumi.Input<BgpSettings?>? bgpSettings,

  /// FQDN of local network gateway.
  final pulumi.Input<String?>? fqdn,

  /// IP address of local network gateway.
  final pulumi.Input<String?>? gatewayIpAddress,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Local network site address space.
  final pulumi.Input<AddressSpace?>? localNetworkAddressSpace,

  /// The name of the local network gateway.
  final pulumi.Input<String?>? localNetworkGatewayName,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BgpSettings,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'fqdn': ?fqdn,
      'gatewayIpAddress': ?gatewayIpAddress,
      'id': ?id,
      'localNetworkAddressSpace':
          ?pulumi.Input.mapOptionalInputValue<
            AddressSpace,
            Map<String, dynamic>
          >(localNetworkAddressSpace, (value) => value.toMap()),
      'localNetworkGatewayName': ?localNetworkGatewayName,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        BgpSettings.fromMap,
      ),
      fqdn: pulumi.decodeOptionalInput(map['fqdn'], pulumi.decodeString),
      gatewayIpAddress: pulumi.decodeOptionalInput(
        map['gatewayIpAddress'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      localNetworkAddressSpace: pulumi.decodeOptionalObjectInput(
        map['localNetworkAddressSpace'],
        AddressSpace.fromMap,
      ),
      localNetworkGatewayName: pulumi.decodeOptionalInput(
        map['localNetworkGatewayName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
