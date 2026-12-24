// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NodeAddress contains information for the node's address.
class const NodeAddress({
  /// The node address.
  required final pulumi.Input<String> address,

  /// Node address type, one of Hostname, ExternalIP or InternalIP.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'address': address, 'type': type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeInput(map['address'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
