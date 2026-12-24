// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApiOauth2PermissionScope({
  /// Delegated permission description that appears in all tenant-wide admin consent experiences, intended to be read by an administrator granting the permission on behalf of all users.
  final pulumi.Input<String?>? adminConsentDescription,

  /// Display name for the delegated permission, intended to be read by an administrator granting the permission on behalf of all users.
  final pulumi.Input<String?>? adminConsentDisplayName,

  /// Determines if the permission scope is enabled. Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// The unique identifier of the delegated permission. Must be a valid UUID.
  ///
  /// &gt; **Tip: Generating a UUID for the `id` field** To generate a value for the `id` field in cases where the actual UUID is not important, you can use the `randomUuid` resource. See the application example in the provider repository.
  required final pulumi.Input<String> id,

  /// Whether this delegated permission should be considered safe for non-admin users to consent to on behalf of themselves, or whether an administrator should be required for consent to the permissions. Defaults to `User`. Possible values are `User` or `Admin`.
  final pulumi.Input<String?>? type,

  /// Delegated permission description that appears in the end user consent experience, intended to be read by a user consenting on their own behalf.
  final pulumi.Input<String?>? userConsentDescription,

  /// Display name for the delegated permission that appears in the end user consent experience.
  final pulumi.Input<String?>? userConsentDisplayName,

  /// The value that is used for the `scp` claim in OAuth 2.0 access tokens.
  ///
  /// &gt; **Default `userImpersonation` Scope** Unlike the Azure Portal, applications created with the Terraform AzureAD provider do not get assigned a default `userImpersonation` scope. You will need to include a block for the `userImpersonation` scope if you need it for your application.
  ///
  /// &gt; **Roles and Permission Scopes** In Azure Active Directory, application roles (`appRole`) and permission scopes (`oauth2PermissionScope`) exported by an application share the same namespace and cannot contain duplicate `value`s. Terraform will attempt to detect this during a plan or apply operation.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'adminConsentDescription': ?adminConsentDescription,
      'adminConsentDisplayName': ?adminConsentDisplayName,
      'enabled': ?enabled,
      'id': id,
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
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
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
