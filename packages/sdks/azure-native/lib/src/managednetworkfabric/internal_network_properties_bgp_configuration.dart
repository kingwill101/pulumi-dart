// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bfd_configuration.dart';
import 'neighbor_address.dart';

/// BGP configuration properties.
class InternalNetworkPropertiesBgpConfiguration {
  /// Allows for routes to be received and processed even if the router detects its own ASN in the AS-Path. 0 is disable, Possible values are 1-10, default is 2.
  final pulumi.Input<int?>? allowAS;

  /// Enable Or Disable state.
  final pulumi.Input<dynamic>? allowASOverride;

  /// Switch configuration description.
  final pulumi.Input<String?>? annotation;

  /// BFD configuration properties
  final pulumi.Input<BfdConfiguration?>? bfdConfiguration;

  /// Originate a defaultRoute. Ex: "True" | "False".
  final pulumi.Input<dynamic>? defaultRouteOriginate;

  /// List of BGP IPv4 Listen Range prefixes.
  final pulumi.Input<List<String>?>? ipv4ListenRangePrefixes;

  /// List with stringified IPv4 Neighbor Addresses.
  final pulumi.Input<List<NeighborAddress>?>? ipv4NeighborAddress;

  /// List of BGP IPv6 Listen Ranges prefixes.
  final pulumi.Input<List<String>?>? ipv6ListenRangePrefixes;

  /// List with stringified IPv6 Neighbor Address.
  final pulumi.Input<List<NeighborAddress>?>? ipv6NeighborAddress;

  /// Peer ASN. Example: 65047.
  final pulumi.Input<double> peerASN;

  /// Creates a new [InternalNetworkPropertiesBgpConfiguration].
  /// [allowAS] Allows for routes to be received and processed even if the router detects its own ASN in the AS-Path. 0 is disable, Possible values are 1-10, default is 2.
  /// [allowASOverride] Enable Or Disable state.
  /// [annotation] Switch configuration description.
  /// [bfdConfiguration] BFD configuration properties
  /// [defaultRouteOriginate] Originate a defaultRoute. Ex: "True" | "False".
  /// [ipv4ListenRangePrefixes] List of BGP IPv4 Listen Range prefixes.
  /// [ipv4NeighborAddress] List with stringified IPv4 Neighbor Addresses.
  /// [ipv6ListenRangePrefixes] List of BGP IPv6 Listen Ranges prefixes.
  /// [ipv6NeighborAddress] List with stringified IPv6 Neighbor Address.
  /// [peerASN] Peer ASN. Example: 65047.
  new({
    pulumi.Input<int?>? allowAS,
    this.allowASOverride,
    this.annotation,
    this.bfdConfiguration,
    this.defaultRouteOriginate,
    this.ipv4ListenRangePrefixes,
    this.ipv4NeighborAddress,
    this.ipv6ListenRangePrefixes,
    this.ipv6NeighborAddress,
    required this.peerASN,
  }) : allowAS = allowAS ?? pulumi.Input.fromValue(2);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowAS': ?allowAS,
      'allowASOverride': ?allowASOverride,
      'annotation': ?annotation,
      'bfdConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BfdConfiguration,
            Map<String, dynamic>
          >(bfdConfiguration, (value) => value.toMap()),
      'defaultRouteOriginate': ?defaultRouteOriginate,
      'ipv4ListenRangePrefixes': ?ipv4ListenRangePrefixes,
      'ipv4NeighborAddress':
          ?pulumi.Input.mapOptionalInputValue<
            List<NeighborAddress>,
            List<Map<String, dynamic>>
          >(
            ipv4NeighborAddress,
            (value) =>
                pulumi.Input.encodeList<NeighborAddress, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ipv6ListenRangePrefixes': ?ipv6ListenRangePrefixes,
      'ipv6NeighborAddress':
          ?pulumi.Input.mapOptionalInputValue<
            List<NeighborAddress>,
            List<Map<String, dynamic>>
          >(
            ipv6NeighborAddress,
            (value) =>
                pulumi.Input.encodeList<NeighborAddress, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'peerASN': peerASN,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowAS: pulumi.decodeOptionalInput(map['allowAS'], pulumi.decodeInt),
      allowASOverride: pulumi.decodeOptionalInput(
        map['allowASOverride'],
        (value) => value,
      ),
      annotation: pulumi.decodeOptionalInput(
        map['annotation'],
        pulumi.decodeString,
      ),
      bfdConfiguration: pulumi.decodeOptionalObjectInput(
        map['bfdConfiguration'],
        BfdConfiguration.fromMap,
      ),
      defaultRouteOriginate: pulumi.decodeOptionalInput(
        map['defaultRouteOriginate'],
        (value) => value,
      ),
      ipv4ListenRangePrefixes: pulumi.decodeOptionalInput(
        map['ipv4ListenRangePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv4NeighborAddress: pulumi.decodeOptionalInput(
        map['ipv4NeighborAddress'],
        (value) => pulumi.decodeObjectList(value, NeighborAddress.fromMap),
      ),
      ipv6ListenRangePrefixes: pulumi.decodeOptionalInput(
        map['ipv6ListenRangePrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      ipv6NeighborAddress: pulumi.decodeOptionalInput(
        map['ipv6NeighborAddress'],
        (value) => pulumi.decodeObjectList(value, NeighborAddress.fromMap),
      ),
      peerASN: pulumi.decodeInput(map['peerASN'], pulumi.decodeNumber),
    );
  }
}
