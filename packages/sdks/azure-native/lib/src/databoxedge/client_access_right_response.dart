// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The mapping between a particular client IP and the type of access client has on the NFS share.
class const ClientAccessRightResponse({
  /// Type of access to be allowed for the client.
  required final pulumi.Input<String> accessPermission,

  /// IP of the client.
  required final pulumi.Input<String> client,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessPermission': accessPermission,
      'client': client,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessPermission: pulumi.decodeInput(
        map['accessPermission'],
        pulumi.decodeString,
      ),
      client: pulumi.decodeInput(map['client'], pulumi.decodeString),
    );
  }
}
