// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetApplicationApiOauth2PermissionScope({
  /// Delegated permission description that appears in all tenant-wide admin consent experiences, intended to be read by an administrator granting the permission on behalf of all users.
  required final pulumi.Input<String> adminConsentDescription,

  /// Display name for the delegated permission, intended to be read by an administrator granting the permission on behalf of all users.
  required final pulumi.Input<String> adminConsentDisplayName,

  /// Determines if the app role is enabled.
  required final pulumi.Input<bool> enabled,

  /// The unique identifier for an app role or OAuth2 permission scope published by the resource application.
  required final pulumi.Input<String> id,

  /// Specifies whether the `id` property references an app role or an OAuth2 permission scope. Possible values are `Role` or `Scope`.
  required final pulumi.Input<String> type,

  /// Delegated permission description that appears in the end user consent experience, intended to be read by a user consenting on their own behalf.
  required final pulumi.Input<String> userConsentDescription,

  /// Display name for the delegated permission that appears in the end user consent experience.
  required final pulumi.Input<String> userConsentDisplayName,

  /// The value that is used for the `roles` claim in ID tokens and OAuth 2.0 access tokens that are authenticating an assigned service or user principal.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminConsentDescription': adminConsentDescription,
      'adminConsentDisplayName': adminConsentDisplayName,
      'enabled': enabled,
      'id': id,
      'type': type,
      'userConsentDescription': userConsentDescription,
      'userConsentDisplayName': userConsentDisplayName,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminConsentDescription: pulumi.decodeInput(
        map['adminConsentDescription'],
        pulumi.decodeString,
      ),
      adminConsentDisplayName: pulumi.decodeInput(
        map['adminConsentDisplayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userConsentDescription: pulumi.decodeInput(
        map['userConsentDescription'],
        pulumi.decodeString,
      ),
      userConsentDisplayName: pulumi.decodeInput(
        map['userConsentDisplayName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
