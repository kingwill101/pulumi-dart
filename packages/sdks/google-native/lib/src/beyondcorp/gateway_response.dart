// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Gateway represents a user facing component that serves as an entrance to enable connectivity.
class const GatewayResponse({
  /// The type of hosting used by the gateway.
  required final pulumi.Input<String> type,

  /// Server-defined URI for this resource.
  required final pulumi.Input<String> uri,

  /// User port reserved on the gateways for this connection, if not specified or zero, the default port is 19443.
  required final pulumi.Input<int> userPort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': type, 'uri': uri, 'userPort': userPort};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
      userPort: pulumi.decodeInput(map['userPort'], pulumi.decodeInt),
    );
  }
}
