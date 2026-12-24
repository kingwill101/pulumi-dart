// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FailoverGroupPartnerServer({
  /// The ID of a partner SQL server to include in the failover group.
  required final pulumi.Input<String> id,

  /// The location of the partner server.
  final pulumi.Input<String?>? location,

  /// The replication role of the partner server. Possible values include `Primary` or `Secondary`.
  final pulumi.Input<String?>? role,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'location': ?location, 'role': ?role};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      role: pulumi.decodeOptionalInput(map['role'], pulumi.decodeString),
    );
  }
}
