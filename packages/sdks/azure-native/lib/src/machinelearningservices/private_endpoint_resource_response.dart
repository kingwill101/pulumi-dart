// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The PE network resource that is linked to this PE connection.
class const PrivateEndpointResourceResponse({
  /// The ARM identifier for Private Endpoint
  required final pulumi.Input<String> id,

  /// The subnetId that the private endpoint is connected to.
  final pulumi.Input<String?>? subnetArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'subnetArmId': ?subnetArmId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      subnetArmId: pulumi.decodeOptionalInput(
        map['subnetArmId'],
        pulumi.decodeString,
      ),
    );
  }
}
