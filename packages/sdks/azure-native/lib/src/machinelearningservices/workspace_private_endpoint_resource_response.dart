// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Private Endpoint resource.
class const WorkspacePrivateEndpointResourceResponse({
  /// e.g. /subscriptions/{networkSubscriptionId}/resourceGroups/{rgName}/providers/Microsoft.Network/privateEndpoints/{privateEndpointName}
  required final pulumi.Input<String> id,

  /// The subnetId that the private endpoint is connected to.
  required final pulumi.Input<String> subnetArmId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'subnetArmId': subnetArmId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      subnetArmId: pulumi.decodeInput(map['subnetArmId'], pulumi.decodeString),
    );
  }
}
