// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_account_id_token_get_account_id_token_args_doc}
/// Arguments for getAccountIdToken.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_account_id_token_get_account_id_token_args_doc}
class const GetAccountIdTokenArgs({
  /// Delegate chain of approvals needed to perform full impersonation. Specify the fully qualified service account name.   Used only when using impersonation mode.
  final pulumi.Input<List<String>?>? delegates,

  /// Include the verified email in the claim. Used only when using impersonation mode.
  final pulumi.Input<bool?>? includeEmail,

  /// The audience claim for the `idToken`.
  required final pulumi.Input<String> targetAudience,

  /// The email of the service account being impersonated.  Used only when using impersonation mode.
  final pulumi.Input<String?>? targetServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegates': ?delegates,
      'includeEmail': ?includeEmail,
      'targetAudience': targetAudience,
      'targetServiceAccount': ?targetServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegates: pulumi.decodeOptionalInput(
        map['delegates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      includeEmail: pulumi.decodeOptionalInput(
        map['includeEmail'],
        pulumi.decodeBool,
      ),
      targetAudience: pulumi.decodeInput(
        map['targetAudience'],
        pulumi.decodeString,
      ),
      targetServiceAccount: pulumi.decodeOptionalInput(
        map['targetServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
