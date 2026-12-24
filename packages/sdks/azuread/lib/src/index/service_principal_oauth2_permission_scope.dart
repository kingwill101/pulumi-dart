// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServicePrincipalOauth2PermissionScope({
  /// Delegated permission description that appears in all tenant-wide admin consent experiences, intended to be read by an administrator granting the permission on behalf of all users.
  final pulumi.Input<String?>? adminConsentDescription,

  /// Display name for the delegated permission, intended to be read by an administrator granting the permission on behalf of all users.
  final pulumi.Input<String?>? adminConsentDisplayName,

  /// Specifies whether the permission scope is enabled.
  final pulumi.Input<bool?>? enabled,

  /// The unique identifier of the delegated permission.
  final pulumi.Input<String?>? id,

  /// Whether this delegated permission should be considered safe for non-admin users to consent to on behalf of themselves, or whether an administrator should be required for consent to the permissions. Possible values are `User` or `Admin`.
  final pulumi.Input<String?>? type,

  /// Delegated permission description that appears in the end user consent experience, intended to be read by a user consenting on their own behalf.
  final pulumi.Input<String?>? userConsentDescription,

  /// Display name for the delegated permission that appears in the end user consent experience.
  final pulumi.Input<String?>? userConsentDisplayName,

  /// The value that is used for the `scp` claim in OAuth 2.0 access tokens.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminConsentDescription': ?adminConsentDescription,
      'adminConsentDisplayName': ?adminConsentDisplayName,
      'enabled': ?enabled,
      'id': ?id,
      'type': ?type,
      'userConsentDescription': ?userConsentDescription,
      'userConsentDisplayName': ?userConsentDisplayName,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      adminConsentDescription: pulumi.decodeOptionalInput(
        map['adminConsentDescription'],
        pulumi.decodeString,
      ),
      adminConsentDisplayName: pulumi.decodeOptionalInput(
        map['adminConsentDisplayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      userConsentDescription: pulumi.decodeOptionalInput(
        map['userConsentDescription'],
        pulumi.decodeString,
      ),
      userConsentDisplayName: pulumi.decodeOptionalInput(
        map['userConsentDisplayName'],
        pulumi.decodeString,
      ),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
