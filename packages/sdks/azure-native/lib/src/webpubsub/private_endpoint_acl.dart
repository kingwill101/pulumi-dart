// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ACL for a private endpoint
class const PrivateEndpointACL({
  /// Allowed request types. The value can be one or more of: ClientConnection, ServerConnection, RESTAPI.
  final pulumi.Input<List<dynamic>?>? allow,

  /// Denied request types. The value can be one or more of: ClientConnection, ServerConnection, RESTAPI.
  final pulumi.Input<List<dynamic>?>? deny,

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
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      deny: pulumi.decodeOptionalInput(
        map['deny'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
