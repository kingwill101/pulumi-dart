// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Private Endpoint resource.
class const PrivateEndpointResponse({
  /// The ARM identifier for Private Endpoint
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
