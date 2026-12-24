// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress.dart';
import 'vnet_configuration.dart';
import 'vwan_configuration.dart';

/// Network settings for Firewall
class const NetworkProfile({
  /// Egress nat IP to use
  final pulumi.Input<List<IPAddress>?>? egressNatIp,

  /// Enable egress NAT, enabled by default
  required final pulumi.Input<dynamic> enableEgressNat,

  /// vnet or vwan, cannot be updated
  required final pulumi.Input<dynamic> networkType,

  /// Array of ipv4 destination address for which source NAT is to be performed
  final pulumi.Input<List<String>?>? privateSourceNatRulesDestination,

  /// List of IPs associated with the Firewall
  required final pulumi.Input<List<IPAddress>> publicIps,

  /// Non-RFC 1918 address
  final pulumi.Input<List<String>?>? trustedRanges,

  /// Vnet configurations
  final pulumi.Input<VnetConfiguration?>? vnetConfiguration,

  /// Vwan configurations
  final pulumi.Input<VwanConfiguration?>? vwanConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressNatIp':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPAddress>,
            List<Map<String, dynamic>>
          >(
            egressNatIp,
            (value) => pulumi.Input.encodeList<IPAddress, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'enableEgressNat': enableEgressNat,
      'networkType': networkType,
      'privateSourceNatRulesDestination': ?privateSourceNatRulesDestination,
      'publicIps':
          pulumi
              .Input.mapInputValue<List<IPAddress>, List<Map<String, dynamic>>>(
            publicIps,
            (value) => pulumi.Input.encodeList<IPAddress, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'trustedRanges': ?trustedRanges,
      'vnetConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VnetConfiguration,
            Map<String, dynamic>
          >(vnetConfiguration, (value) => value.toMap()),
      'vwanConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VwanConfiguration,
            Map<String, dynamic>
          >(vwanConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressNatIp: pulumi.decodeOptionalInput(
        map['egressNatIp'],
        (value) => pulumi.decodeObjectList(value, IPAddress.fromMap),
      ),
      enableEgressNat: pulumi.decodeInput(
        map['enableEgressNat'],
        (value) => value,
      ),
      networkType: pulumi.decodeInput(map['networkType'], (value) => value),
      privateSourceNatRulesDestination: pulumi.decodeOptionalInput(
        map['privateSourceNatRulesDestination'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIps: pulumi.decodeInput(
        map['publicIps'],
        (value) => pulumi.decodeObjectList(value, IPAddress.fromMap),
      ),
      trustedRanges: pulumi.decodeOptionalInput(
        map['trustedRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vnetConfiguration: pulumi.decodeOptionalObjectInput(
        map['vnetConfiguration'],
        VnetConfiguration.fromMap,
      ),
      vwanConfiguration: pulumi.decodeOptionalObjectInput(
        map['vwanConfiguration'],
        VwanConfiguration.fromMap,
      ),
    );
  }
}
