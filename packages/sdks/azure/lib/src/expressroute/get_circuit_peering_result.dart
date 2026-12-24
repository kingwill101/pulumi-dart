// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getCircuitPeering.
class const GetCircuitPeeringResult({
  /// The ASN used by Azure for the peering.
  final int? azureAsn,
  final String? expressRouteCircuitName,
  final String? gatewayManagerEtag,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Indicates if IPv4 is enabled.
  final bool? ipv4Enabled,
  final int? peerAsn,

  /// The type of the ExpressRoute Circuit Peering.
  final String? peeringType,

  /// The primary port used by Azure for this peering.
  final String? primaryAzurePort,

  /// The primary peer address prefix.
  final String? primaryPeerAddressPrefix,
  final String? resourceGroupName,
  final String? routeFilterId,

  /// The secondary port used by Azure for this peering.
  final String? secondaryAzurePort,

  /// The secondary peer address prefix.
  final String? secondaryPeerAddressPrefix,
  final String? sharedKey,

  /// The VLAN ID used for this peering.
  final int? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureAsn': ?azureAsn,
      'expressRouteCircuitName': ?expressRouteCircuitName,
      'gatewayManagerEtag': ?gatewayManagerEtag,
      'id': ?id,
      'ipv4Enabled': ?ipv4Enabled,
      'peerAsn': ?peerAsn,
      'peeringType': ?peeringType,
      'primaryAzurePort': ?primaryAzurePort,
      'primaryPeerAddressPrefix': ?primaryPeerAddressPrefix,
      'resourceGroupName': ?resourceGroupName,
      'routeFilterId': ?routeFilterId,
      'secondaryAzurePort': ?secondaryAzurePort,
      'secondaryPeerAddressPrefix': ?secondaryPeerAddressPrefix,
      'sharedKey': ?sharedKey,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureAsn: pulumi.decodeOptional(map['azureAsn'], pulumi.decodeInt),
      expressRouteCircuitName: pulumi.decodeOptional(
        map['expressRouteCircuitName'],
        pulumi.decodeString,
      ),
      gatewayManagerEtag: pulumi.decodeOptional(
        map['gatewayManagerEtag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipv4Enabled: pulumi.decodeOptional(map['ipv4Enabled'], pulumi.decodeBool),
      peerAsn: pulumi.decodeOptional(map['peerAsn'], pulumi.decodeInt),
      peeringType: pulumi.decodeOptional(
        map['peeringType'],
        pulumi.decodeString,
      ),
      primaryAzurePort: pulumi.decodeOptional(
        map['primaryAzurePort'],
        pulumi.decodeString,
      ),
      primaryPeerAddressPrefix: pulumi.decodeOptional(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      routeFilterId: pulumi.decodeOptional(
        map['routeFilterId'],
        pulumi.decodeString,
      ),
      secondaryAzurePort: pulumi.decodeOptional(
        map['secondaryAzurePort'],
        pulumi.decodeString,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeOptional(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeOptional(map['sharedKey'], pulumi.decodeString),
      vlanId: pulumi.decodeOptional(map['vlanId'], pulumi.decodeInt),
    );
  }
}
