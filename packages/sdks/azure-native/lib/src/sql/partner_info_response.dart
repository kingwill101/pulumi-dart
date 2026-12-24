// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Partner server information for the failover group.
class const PartnerInfoResponse({
  /// Resource identifier of the partner server.
  required final pulumi.Input<String> id,

  /// Geo location of the partner server.
  required final pulumi.Input<String> location,

  /// Replication role of the partner server.
  required final pulumi.Input<String> replicationRole,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'location': location,
      'replicationRole': replicationRole,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      replicationRole: pulumi.decodeInput(
        map['replicationRole'],
        pulumi.decodeString,
      ),
    );
  }
}
