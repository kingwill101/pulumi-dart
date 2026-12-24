// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A network.
class const NetworkAddressResponse({
  /// IPv4 address to be assigned to the server.
  required final pulumi.Input<String> address,

  /// Name of the existing network to use.
  required final pulumi.Input<String> existingNetworkId,

  /// Id of the network to use, within the same ProvisioningConfig request.
  required final pulumi.Input<String> networkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': address,
      'existingNetworkId': existingNetworkId,
      'networkId': networkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      existingNetworkId: pulumi.decodeInput(
        map['existingNetworkId'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeInput(map['networkId'], pulumi.decodeString),
    );
  }
}
