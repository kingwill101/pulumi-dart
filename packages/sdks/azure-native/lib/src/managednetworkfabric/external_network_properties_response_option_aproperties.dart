// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bfd_configuration_response.dart';

/// option A properties object
class ExternalNetworkPropertiesResponseOptionAProperties {
  /// BFD configuration properties
  final pulumi.Input<BfdConfigurationResponse?>? bfdConfiguration;

  /// Egress Acl. ARM resource ID of Access Control Lists.
  final pulumi.Input<String?>? egressAclId;

  /// Fabric ASN number. Example 65001
  final pulumi.Input<double> fabricASN;

  /// Ingress Acl. ARM resource ID of Access Control Lists.
  final pulumi.Input<String?>? ingressAclId;

  /// MTU to use for option A peering.
  final pulumi.Input<int?>? mtu;

  /// Peer ASN number.Example : 28
  final pulumi.Input<double> peerASN;

  /// IPv4 Address Prefix.
  final pulumi.Input<String?>? primaryIpv4Prefix;

  /// IPv6 Address Prefix.
  final pulumi.Input<String?>? primaryIpv6Prefix;

  /// Secondary IPv4 Address Prefix.
  final pulumi.Input<String?>? secondaryIpv4Prefix;

  /// Secondary IPv6 Address Prefix.
  final pulumi.Input<String?>? secondaryIpv6Prefix;

  /// Vlan identifier. Example : 501
  final pulumi.Input<int> vlanId;

  /// Creates a new [ExternalNetworkPropertiesResponseOptionAProperties].
  /// [bfdConfiguration] BFD configuration properties
  /// [egressAclId] Egress Acl. ARM resource ID of Access Control Lists.
  /// [fabricASN] Fabric ASN number. Example 65001
  /// [ingressAclId] Ingress Acl. ARM resource ID of Access Control Lists.
  /// [mtu] MTU to use for option A peering.
  /// [peerASN] Peer ASN number.Example : 28
  /// [primaryIpv4Prefix] IPv4 Address Prefix.
  /// [primaryIpv6Prefix] IPv6 Address Prefix.
  /// [secondaryIpv4Prefix] Secondary IPv4 Address Prefix.
  /// [secondaryIpv6Prefix] Secondary IPv6 Address Prefix.
  /// [vlanId] Vlan identifier. Example : 501
  new({
    this.bfdConfiguration,
    this.egressAclId,
    required this.fabricASN,
    this.ingressAclId,
    pulumi.Input<int?>? mtu,
    required this.peerASN,
    this.primaryIpv4Prefix,
    this.primaryIpv6Prefix,
    this.secondaryIpv4Prefix,
    this.secondaryIpv6Prefix,
    required this.vlanId,
  }) : mtu = mtu ?? pulumi.Input.fromValue(1500);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bfdConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            BfdConfigurationResponse,
            Map<String, dynamic>
          >(bfdConfiguration, (value) => value.toMap()),
      'egressAclId': ?egressAclId,
      'fabricASN': fabricASN,
      'ingressAclId': ?ingressAclId,
      'mtu': ?mtu,
      'peerASN': peerASN,
      'primaryIpv4Prefix': ?primaryIpv4Prefix,
      'primaryIpv6Prefix': ?primaryIpv6Prefix,
      'secondaryIpv4Prefix': ?secondaryIpv4Prefix,
      'secondaryIpv6Prefix': ?secondaryIpv6Prefix,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bfdConfiguration: pulumi.decodeOptionalObjectInput(
        map['bfdConfiguration'],
        BfdConfigurationResponse.fromMap,
      ),
      egressAclId: pulumi.decodeOptionalInput(
        map['egressAclId'],
        pulumi.decodeString,
      ),
      fabricASN: pulumi.decodeInput(map['fabricASN'], pulumi.decodeNumber),
      ingressAclId: pulumi.decodeOptionalInput(
        map['ingressAclId'],
        pulumi.decodeString,
      ),
      mtu: pulumi.decodeOptionalInput(map['mtu'], pulumi.decodeInt),
      peerASN: pulumi.decodeInput(map['peerASN'], pulumi.decodeNumber),
      primaryIpv4Prefix: pulumi.decodeOptionalInput(
        map['primaryIpv4Prefix'],
        pulumi.decodeString,
      ),
      primaryIpv6Prefix: pulumi.decodeOptionalInput(
        map['primaryIpv6Prefix'],
        pulumi.decodeString,
      ),
      secondaryIpv4Prefix: pulumi.decodeOptionalInput(
        map['secondaryIpv4Prefix'],
        pulumi.decodeString,
      ),
      secondaryIpv6Prefix: pulumi.decodeOptionalInput(
        map['secondaryIpv6Prefix'],
        pulumi.decodeString,
      ),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
