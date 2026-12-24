// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Network ACL
class const NetworkACL({
  /// Allowed request types. The value can be one or more of: ClientConnection, ServerConnection, RESTAPI.
  final pulumi.Input<List<dynamic>?>? allow,

  /// Denied request types. The value can be one or more of: ClientConnection, ServerConnection, RESTAPI.
  final pulumi.Input<List<dynamic>?>? deny,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'allow': ?allow, 'deny': ?deny};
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
    );
  }
}
