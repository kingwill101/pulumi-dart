// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_hc_vpn_gateway_param.dart';
import 'get_hc_vpn_gateway_vpn_interface.dart';

/// Result data returned by getHcVpnGateway.
class const GetHcVpnGatewayResult({
  final String? deletionPolicy,
  final String? description,
  final Map<String, String>? effectiveLabels,
  final String? gatewayIpVersion,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? labelFingerprint,
  final Map<String, String>? labels,
  final String? name,
  final String? network,
  final List<GetHcVpnGatewayParam>? params,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? region,
  final String? selfLink,
  final String? stackType,
  final List<GetHcVpnGatewayVpnInterface>? vpnInterfaces,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'effectiveLabels': ?effectiveLabels,
      'gatewayIpVersion': ?gatewayIpVersion,
      'id': ?id,
      'labelFingerprint': ?labelFingerprint,
      'labels': ?labels,
      'name': ?name,
      'network': ?network,
      'params': ?switch (params) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetHcVpnGatewayParam, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'region': ?region,
      'selfLink': ?selfLink,
      'stackType': ?stackType,
      'vpnInterfaces': ?switch (vpnInterfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetHcVpnGatewayVpnInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      gatewayIpVersion: pulumi.decodeOptional(
        map['gatewayIpVersion'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      labelFingerprint: pulumi.decodeOptional(
        map['labelFingerprint'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      network: pulumi.decodeOptional(map['network'], pulumi.decodeString),
      params: pulumi.decodeOptional(
        map['params'],
        (value) => pulumi.decodeObjectList(value, GetHcVpnGatewayParam.fromMap),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      selfLink: pulumi.decodeOptional(map['selfLink'], pulumi.decodeString),
      stackType: pulumi.decodeOptional(map['stackType'], pulumi.decodeString),
      vpnInterfaces: pulumi.decodeOptional(
        map['vpnInterfaces'],
        (value) =>
            pulumi.decodeObjectList(value, GetHcVpnGatewayVpnInterface.fromMap),
      ),
    );
  }
}
