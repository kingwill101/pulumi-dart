// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The private endpoint property of a private endpoint connection.
class const PrivateEndpointResponse({
  /// The resource identifier.
  required final pulumi.Input<String> id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeInput(map['id'], pulumi.decodeString));
  }
}
