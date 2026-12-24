// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServicePrincipalAppRole({
  /// Specifies whether this app role definition can be assigned to users and groups, or to other applications (that are accessing this application in daemon service scenarios). Possible values are: `User` and `Application`, or both.
  required final pulumi.Input<List<String>> allowedMemberTypes,

  /// Permission help text that appears in the admin app assignment and consent experiences.
  required final pulumi.Input<String> description,

  /// The display name of the application associated with this service principal.
  required final pulumi.Input<String> displayName,

  /// Determines if the permission scope is enabled.
  required final pulumi.Input<bool> enabled,

  /// The unique identifier of the delegated permission. Must be a valid UUID.
  required final pulumi.Input<String> id,

  /// The value that is used for the `scp` claim in OAuth 2.0 access tokens.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedMemberTypes': allowedMemberTypes,
      'description': description,
      'displayName': displayName,
      'enabled': enabled,
      'id': id,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMemberTypes: pulumi.decodeInput(
        map['allowedMemberTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
