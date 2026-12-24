// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Fluid Relay endpoints for this server
class const FluidRelayEndpointsResponse({
  /// The Fluid Relay Orderer endpoints.
  required final pulumi.Input<List<String>> ordererEndpoints,

  /// The Fluid Relay service endpoints.
  required final pulumi.Input<List<String>> serviceEndpoints,

  /// The Fluid Relay storage endpoints.
  required final pulumi.Input<List<String>> storageEndpoints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ordererEndpoints': ordererEndpoints,
      'serviceEndpoints': serviceEndpoints,
      'storageEndpoints': storageEndpoints,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ordererEndpoints: pulumi.decodeInput(
        map['ordererEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceEndpoints: pulumi.decodeInput(
        map['serviceEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      storageEndpoints: pulumi.decodeInput(
        map['storageEndpoints'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
