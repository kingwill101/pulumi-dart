// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents a Private Endpoint that is connected to Notification Hubs namespace using Private Endpoint Connection.
class const RemotePrivateEndpointConnectionResponse({
  /// ARM resource ID of the Private Endpoint. This may belong to different subscription and resource group than a Notification Hubs namespace.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
