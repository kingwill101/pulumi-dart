// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ipaddress_response.dart';
import 'vnet_configuration_response.dart';
import 'vwan_configuration_response.dart';

/// Network settings for Firewall
class const NetworkProfileResponse({
  /// Egress nat IP to use
  final pulumi.Input<List<IPAddressResponse>?>? egressNatIp,

  /// Enable egress NAT, enabled by default
  required final pulumi.Input<String> enableEgressNat,

  /// vnet or vwan, cannot be updated
  required final pulumi.Input<String> networkType,

  /// Array of ipv4 destination address for which source NAT is to be performed
  final pulumi.Input<List<String>?>? privateSourceNatRulesDestination,

  /// List of IPs associated with the Firewall
  required final pulumi.Input<List<IPAddressResponse>> publicIps,

  /// Non-RFC 1918 address
  final pulumi.Input<List<String>?>? trustedRanges,

  /// Vnet configurations
  final pulumi.Input<VnetConfigurationResponse?>? vnetConfiguration,

  /// Vwan configurations
  final pulumi.Input<VwanConfigurationResponse?>? vwanConfiguration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'egressNatIp':
          ?pulumi.Input.mapOptionalInputValue<
            List<IPAddressResponse>,
            List<Map<String, dynamic>>
          >(
            egressNatIp,
            (value) =>
                pulumi.Input.encodeList<
                  IPAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enableEgressNat': enableEgressNat,
      'networkType': networkType,
      'privateSourceNatRulesDestination': ?privateSourceNatRulesDestination,
      'publicIps':
          pulumi.Input.mapInputValue<
            List<IPAddressResponse>,
            List<Map<String, dynamic>>
          >(
            publicIps,
            (value) =>
                pulumi.Input.encodeList<
                  IPAddressResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'trustedRanges': ?trustedRanges,
      'vnetConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VnetConfigurationResponse,
            Map<String, dynamic>
          >(vnetConfiguration, (value) => value.toMap()),
      'vwanConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            VwanConfigurationResponse,
            Map<String, dynamic>
          >(vwanConfiguration, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      egressNatIp: pulumi.decodeOptionalInput(
        map['egressNatIp'],
        (value) => pulumi.decodeObjectList(value, IPAddressResponse.fromMap),
      ),
      enableEgressNat: pulumi.decodeInput(
        map['enableEgressNat'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
      privateSourceNatRulesDestination: pulumi.decodeOptionalInput(
        map['privateSourceNatRulesDestination'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      publicIps: pulumi.decodeInput(
        map['publicIps'],
        (value) => pulumi.decodeObjectList(value, IPAddressResponse.fromMap),
      ),
      trustedRanges: pulumi.decodeOptionalInput(
        map['trustedRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      vnetConfiguration: pulumi.decodeOptionalObjectInput(
        map['vnetConfiguration'],
        VnetConfigurationResponse.fromMap,
      ),
      vwanConfiguration: pulumi.decodeOptionalObjectInput(
        map['vwanConfiguration'],
        VwanConfigurationResponse.fromMap,
      ),
    );
  }
}
