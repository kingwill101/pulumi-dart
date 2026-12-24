// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A network.
class const NetworkAddress({
  /// IPv4 address to be assigned to the server.
  final pulumi.Input<String?>? address,

  /// Name of the existing network to use.
  final pulumi.Input<String?>? existingNetworkId,

  /// Id of the network to use, within the same ProvisioningConfig request.
  final pulumi.Input<String?>? networkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'existingNetworkId': ?existingNetworkId,
      'networkId': ?networkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(map['address'], pulumi.decodeString),
      existingNetworkId: pulumi.decodeOptionalInput(
        map['existingNetworkId'],
        pulumi.decodeString,
      ),
      networkId: pulumi.decodeOptionalInput(
        map['networkId'],
        pulumi.decodeString,
      ),
    );
  }
}
