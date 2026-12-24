// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_network_gateway_bgp_settings.dart';

/// {@template pulumi_network_local_network_gateway_local_network_gateway_args_doc}
/// The set of arguments for LocalNetworkGateway.
/// {@endtemplate}
/// {@macro pulumi_network_local_network_gateway_local_network_gateway_args_doc}
class const LocalNetworkGatewayArgs({
  /// The list of string CIDRs representing the address spaces the gateway exposes.
  final pulumi.Input<List<String>?>? addressSpaces,

  /// A `bgpSettings` block as defined below containing the Local Network Gateway's BGP speaker settings.
  final pulumi.Input<LocalNetworkGatewayBgpSettings?>? bgpSettings,

  /// The gateway IP address to connect with.
  final pulumi.Input<String?>? gatewayAddress,

  /// The gateway FQDN to connect with.
  ///
  /// &gt; **Note:** Either `gatewayAddress` or `gatewayFqdn` should be specified.
  final pulumi.Input<String?>? gatewayFqdn,

  /// The location/region where the local network gateway is created. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name of the local network gateway. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The name of the resource group in which to create the local network gateway. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addressSpaces': ?addressSpaces,
      'bgpSettings':
          ?pulumi.Input.mapOptionalInputValue<
            LocalNetworkGatewayBgpSettings,
            Map<String, dynamic>
          >(bgpSettings, (value) => value.toMap()),
      'gatewayAddress': ?gatewayAddress,
      'gatewayFqdn': ?gatewayFqdn,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addressSpaces: pulumi.decodeOptionalInput(
        map['addressSpaces'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      bgpSettings: pulumi.decodeOptionalObjectInput(
        map['bgpSettings'],
        LocalNetworkGatewayBgpSettings.fromMap,
      ),
      gatewayAddress: pulumi.decodeOptionalInput(
        map['gatewayAddress'],
        pulumi.decodeString,
      ),
      gatewayFqdn: pulumi.decodeOptionalInput(
        map['gatewayFqdn'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
