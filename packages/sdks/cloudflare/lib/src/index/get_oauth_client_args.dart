// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_oauth_client_get_oauth_client_args_doc}
/// Arguments for getOauthClient.
/// {@endtemplate}
/// {@macro pulumi_index_get_oauth_client_get_oauth_client_args_doc}
class const GetOauthClientArgs({
  /// Account identifier tag.
  required final pulumi.Input<String> accountId,

  /// The unique identifier for an OAuth client.
  required final pulumi.Input<String> oauthClientId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'oauthClientId': oauthClientId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      oauthClientId: pulumi.decodeInput(
        map['oauthClientId'],
        pulumi.decodeString,
      ),
    );
  }
}
