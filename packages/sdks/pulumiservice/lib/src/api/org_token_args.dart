// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_tokens_org_token_args_doc}
/// The set of arguments for OrgToken.
/// {@endtemplate}
/// {@macro pulumi_api_tokens_org_token_args_doc}
class const OrgTokenArgs({
  /// Whether the entity has admin privileges
  required final pulumi.Input<bool> admin,

  /// The description
  required final pulumi.Input<String> description,

  /// The expiration time
  required final pulumi.Input<int> expires,

  /// The display name of the token. Must be between 1 and 40 characters.
  required final pulumi.Input<String> name,

  /// The organization name
  required final pulumi.Input<String> orgName,

  /// Audit log reason for creating this token
  final pulumi.Input<String?>? reason,

  /// The role identifier
  final pulumi.Input<String?>? roleID,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'admin': admin,
      'description': description,
      'expires': expires,
      'name': name,
      'orgName': orgName,
      'reason': ?reason,
      'roleID': ?roleID,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      admin: pulumi.decodeInput(map['admin'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expires: pulumi.decodeInput(map['expires'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
      reason: pulumi.decodeOptionalInput(map['reason'], pulumi.decodeString),
      roleID: pulumi.decodeOptionalInput(map['roleID'], pulumi.decodeString),
    );
  }
}
