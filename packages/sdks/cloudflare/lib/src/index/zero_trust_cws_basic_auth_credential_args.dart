// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_zero_trust_cws_basic_auth_credential_zero_trust_cws_basic_auth_credential_args_doc}
/// The set of arguments for ZeroTrustCwsBasicAuthCredential.
/// {@endtemplate}
/// {@macro pulumi_index_zero_trust_cws_basic_auth_credential_zero_trust_cws_basic_auth_credential_args_doc}
class const ZeroTrustCwsBasicAuthCredentialArgs({
  /// Cloudflare account ID (32-character hexadecimal string)
  required final pulumi.Input<String> accountId,

  /// Login presented by the client. Printable ASCII only, excluding space and colon.
  required final pulumi.Input<String> username,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'username': username};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      username: pulumi.decodeInput(map['username'], pulumi.decodeString),
    );
  }
}
