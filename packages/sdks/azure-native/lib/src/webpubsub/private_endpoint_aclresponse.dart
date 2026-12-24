// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ACL for a private endpoint
class const PrivateEndpointACLResponse({
  /// Allowed request types. The value can be one or more of: ClientConnection, ServerConnection, RESTAPI.
  final pulumi.Input<List<String>?>? allow,

  /// Denied request types. The value can be one or more of: ClientConnection, ServerConnection, RESTAPI.
  final pulumi.Input<List<String>?>? deny,

  /// Name of the private endpoint connection
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allow': ?allow, 'deny': ?deny, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allow: pulumi.decodeOptionalInput(
        map['allow'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      deny: pulumi.decodeOptionalInput(
        map['deny'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
