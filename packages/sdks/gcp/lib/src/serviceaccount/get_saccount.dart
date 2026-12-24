// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSAccount({
  /// The Google service account ID (the part before the `@` sign in the `email`)
  required final pulumi.Input<String> accountId,

  /// Whether a service account is disabled or not.
  required final pulumi.Input<bool> disabled,

  /// The display name for the service account.
  required final pulumi.Input<String> displayName,

  /// The e-mail address of the service account. This value
  /// should be referenced from any `gcp.organizations.getIAMPolicy` data sources
  /// that would grant the service account privileges.
  required final pulumi.Input<String> email,

  /// The Identity of the service account in the form `serviceAccount:{email}`. This value is often used to refer to the service account in order to grant IAM permissions.
  required final pulumi.Input<String> member,

  /// The fully-qualified name of the service account.
  required final pulumi.Input<String> name,

  /// The unique id of the service account.
  required final pulumi.Input<String> uniqueId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'disabled': disabled,
      'displayName': displayName,
      'email': email,
      'member': member,
      'name': name,
      'uniqueId': uniqueId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      email: pulumi.decodeInput(map['email'], pulumi.decodeString),
      member: pulumi.decodeInput(map['member'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      uniqueId: pulumi.decodeInput(map['uniqueId'], pulumi.decodeString),
    );
  }
}
