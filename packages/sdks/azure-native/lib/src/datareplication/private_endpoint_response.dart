// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represent private Endpoint network resource that is linked to the Private Endpoint connection.
class const PrivateEndpointResponse({
  /// Gets or sets the id.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
