// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_account_jwt_get_account_jwt_args_doc}
/// Arguments for getAccountJwt.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_account_jwt_get_account_jwt_args_doc}
class const GetAccountJwtArgs({
  /// Delegate chain of approvals needed to perform full impersonation. Specify the fully qualified service account name.
  final pulumi.Input<List<String>?>? delegates,

  /// Number of seconds until the JWT expires. If set and non-zero an `exp` claim will be added to the payload derived from the current timestamp plus expiresIn seconds.
  final pulumi.Input<int?>? expiresIn,

  /// The JSON-encoded JWT claims set to include in the self-signed JWT.
  required final pulumi.Input<String> payload,

  /// The email of the service account that will sign the JWT.
  required final pulumi.Input<String> targetServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegates': ?delegates,
      'expiresIn': ?expiresIn,
      'payload': payload,
      'targetServiceAccount': targetServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegates: pulumi.decodeOptionalInput(
        map['delegates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      expiresIn: pulumi.decodeOptionalInput(map['expiresIn'], pulumi.decodeInt),
      payload: pulumi.decodeInput(map['payload'], pulumi.decodeString),
      targetServiceAccount: pulumi.decodeInput(
        map['targetServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
