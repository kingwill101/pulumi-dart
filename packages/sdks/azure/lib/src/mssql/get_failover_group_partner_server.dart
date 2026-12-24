// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFailoverGroupPartnerServer({
  /// The ID of the partner SQL server.
  required final pulumi.Input<String> id,

  /// The location of the partner server.
  required final pulumi.Input<String> location,

  /// The replication role of the partner server.
  required final pulumi.Input<String> role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'location': location, 'role': role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      role: pulumi.decodeInput(map['role'], pulumi.decodeString),
    );
  }
}
