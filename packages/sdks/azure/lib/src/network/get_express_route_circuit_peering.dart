// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetExpressRouteCircuitPeering({
  /// The Either a 16-bit or a 32-bit ASN for Azure.
  required final pulumi.Input<int> azureAsn,

  /// The Either a 16-bit or a 32-bit ASN. Can either be public or private.
  required final pulumi.Input<int> peerAsn,

  /// The type of the ExpressRoute Circuit Peering. Acceptable values include `AzurePrivatePeering`, `AzurePublicPeering` and `MicrosoftPeering`. Changing this forces a new resource to be created.
  required final pulumi.Input<String> peeringType,

  /// A `/30` subnet for the primary link.
  required final pulumi.Input<String> primaryPeerAddressPrefix,

  /// A `/30` subnet for the secondary link.
  required final pulumi.Input<String> secondaryPeerAddressPrefix,

  /// The shared key. Can be a maximum of 25 characters.
  required final pulumi.Input<String> sharedKey,

  /// A valid VLAN ID to establish this peering on.
  required final pulumi.Input<int> vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureAsn': azureAsn,
      'peerAsn': peerAsn,
      'peeringType': peeringType,
      'primaryPeerAddressPrefix': primaryPeerAddressPrefix,
      'secondaryPeerAddressPrefix': secondaryPeerAddressPrefix,
      'sharedKey': sharedKey,
      'vlanId': vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureAsn: pulumi.decodeInput(map['azureAsn'], pulumi.decodeInt),
      peerAsn: pulumi.decodeInput(map['peerAsn'], pulumi.decodeInt),
      peeringType: pulumi.decodeInput(map['peeringType'], pulumi.decodeString),
      primaryPeerAddressPrefix: pulumi.decodeInput(
        map['primaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      secondaryPeerAddressPrefix: pulumi.decodeInput(
        map['secondaryPeerAddressPrefix'],
        pulumi.decodeString,
      ),
      sharedKey: pulumi.decodeInput(map['sharedKey'], pulumi.decodeString),
      vlanId: pulumi.decodeInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
