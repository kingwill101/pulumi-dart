// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServicePrincipalAppRole({
  /// Specifies whether this app role definition can be assigned to users and groups, or to other applications (that are accessing this application in a standalone scenario). Possible values are: `User` and `Application`, or both.
  final pulumi.Input<List<String>?>? allowedMemberTypes,

  /// A description of the service principal provided for internal end-users.
  final pulumi.Input<String?>? description,

  /// Display name for the app role that appears during app role assignment and in consent experiences.
  final pulumi.Input<String?>? displayName,

  /// Specifies whether the permission scope is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The unique identifier of the delegated permission.
  final pulumi.Input<String?>? id,

  /// The value that is used for the `scp` claim in OAuth 2.0 access tokens.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedMemberTypes': ?allowedMemberTypes,
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'id': ?id,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedMemberTypes: pulumi.decodeOptionalInput(
        map['allowedMemberTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
