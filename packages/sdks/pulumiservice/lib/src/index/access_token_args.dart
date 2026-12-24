// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_access_token_args_doc}
/// The set of arguments for AccessToken.
/// {@endtemplate}
/// {@macro pulumi_index_access_token_args_doc}
class const AccessTokenArgs({
  /// Description of the access token.
  required final pulumi.Input<String> description,

  /// When the token expires, as an RFC 3339 date-time such as `2027-06-30T17:00:00Z`. Omit it for a token that never expires. Pulumi Cloud rejects an expiry that is in the past or more than two years away.
  final pulumi.Input<String?>? expires,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'expires': ?expires};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      expires: pulumi.decodeOptionalInput(map['expires'], pulumi.decodeString),
    );
  }
}
