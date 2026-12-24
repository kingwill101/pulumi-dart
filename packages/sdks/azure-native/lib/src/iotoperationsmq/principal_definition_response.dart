// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// PrincipalDefinition properties of Basic Rule
class const PrincipalDefinitionResponse({
  /// A list of key-value pairs that match the attributes of the clients. The attributes are case-sensitive and must match the attributes provided by the clients during authentication.
  final pulumi.Input<List<Map<String, String>>?>? attributes,

  /// A list of client IDs that match the clients. The client IDs are case-sensitive and must match the client IDs provided by the clients during connection.
  final pulumi.Input<List<String>?>? clientids,

  /// A list of usernames that match the clients. The usernames are case-sensitive and must match the usernames provided by the clients during authentication.
  final pulumi.Input<List<String>?>? usernames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes': ?attributes,
      'clientids': ?clientids,
      'usernames': ?usernames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalInput(
        map['attributes'],
        (value) => pulumi.decodeList(
          value,
          (value) => pulumi.decodeMap(value, pulumi.decodeString),
        ),
      ),
      clientids: pulumi.decodeOptionalInput(
        map['clientids'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      usernames: pulumi.decodeOptionalInput(
        map['usernames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
