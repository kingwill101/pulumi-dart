// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Server info for the server trust group.
class const ServerInfoResponse({
  /// Server Id.
  required final pulumi.Input<String> serverId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serverId': serverId};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serverId: pulumi.decodeInput(map['serverId'], pulumi.decodeString),
    );
  }
}
