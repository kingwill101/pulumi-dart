// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileSalesforceProfileUserCredentials({
  /// Password of the user.
  final pulumi.Input<String?>? password,

  /// A reference to a Secret Manager resource name storing the user's password.
  final pulumi.Input<String?>? secretManagerStoredPassword,

  /// A reference to a Secret Manager resource name storing the user's security token.
  ///
  /// &lt;a name="nestedSalesforceProfileOauth2ClientCredentials"&gt;&lt;/a&gt;The `oauth2ClientCredentials` block supports:
  final pulumi.Input<String?>? secretManagerStoredSecurityToken,

  /// Security token of the user.
  final pulumi.Input<String?>? securityToken,

  /// Username to use for authentication.
  final pulumi.Input<String?>? username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'password': ?password,
      'secretManagerStoredPassword': ?secretManagerStoredPassword,
      'secretManagerStoredSecurityToken': ?secretManagerStoredSecurityToken,
      'securityToken': ?securityToken,
      'username': ?username,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      secretManagerStoredPassword: pulumi.decodeOptionalInput(
        map['secretManagerStoredPassword'],
        pulumi.decodeString,
      ),
      secretManagerStoredSecurityToken: pulumi.decodeOptionalInput(
        map['secretManagerStoredSecurityToken'],
        pulumi.decodeString,
      ),
      securityToken: pulumi.decodeOptionalInput(
        map['securityToken'],
        pulumi.decodeString,
      ),
      username: pulumi.decodeOptionalInput(
        map['username'],
        pulumi.decodeString,
      ),
    );
  }
}
