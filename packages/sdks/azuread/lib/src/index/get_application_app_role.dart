// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationAppRole({
  /// Specifies whether this app role definition can be assigned to users and groups, or to other applications (that are accessing this application in a standalone scenario). Possible values are `User` or `Application`, or both.
  required final pulumi.Input<List<String>> allowedMemberTypes,

  /// Description of the app role that appears when the role is being assigned and, if the role functions as an application permissions, during the consent experiences.
  required final pulumi.Input<String> description,

  /// Specifies the display name of the application.
  required final pulumi.Input<String> displayName,

  /// Determines if the app role is enabled.
  required final pulumi.Input<bool> enabled,

  /// The unique identifier for an app role or OAuth2 permission scope published by the resource application.
  required final pulumi.Input<String> id,

  /// The value that is used for the `roles` claim in ID tokens and OAuth 2.0 access tokens that are authenticating an assigned service or user principal.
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
