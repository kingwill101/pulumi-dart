// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connect_peer_configuration_bgp_configuration.dart';

class const ConnectPeerConfiguration({
  /// BGP configurations of the Connect peer. See `bgpConfigurations` Block for details.
  final pulumi.Input<List<ConnectPeerConfigurationBgpConfiguration>?>?
  bgpConfigurations,

  /// Connect peer core network address.
  final pulumi.Input<String?>? coreNetworkAddress,

  /// Inside IP addresses used for BGP peering. Required when the Connect attachment protocol is `GRE`. See `aws.networkmanager.ConnectAttachment` for details.
  final pulumi.Input<List<String>?>? insideCidrBlocks,

  /// Connect peer address.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? peerAddress,

  /// Tunnel protocol used for the Connect peer.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bgpConfigurations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectPeerConfigurationBgpConfiguration>,
            List<Map<String, dynamic>>
          >(
            bgpConfigurations,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectPeerConfigurationBgpConfiguration,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'coreNetworkAddress': ?coreNetworkAddress,
      'insideCidrBlocks': ?insideCidrBlocks,
      'peerAddress': ?peerAddress,
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bgpConfigurations: pulumi.decodeOptionalInput(
        map['bgpConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          ConnectPeerConfigurationBgpConfiguration.fromMap,
        ),
      ),
      coreNetworkAddress: pulumi.decodeOptionalInput(
        map['coreNetworkAddress'],
        pulumi.decodeString,
      ),
      insideCidrBlocks: pulumi.decodeOptionalInput(
        map['insideCidrBlocks'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      peerAddress: pulumi.decodeOptionalInput(
        map['peerAddress'],
        pulumi.decodeString,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
