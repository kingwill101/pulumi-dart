// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_account_access_token_get_account_access_token_args_doc}
/// Arguments for getAccountAccessToken.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_account_access_token_get_account_access_token_args_doc}
class const GetAccountAccessTokenArgs({
  /// Delegate chain of approvals needed to perform full impersonation. Specify the fully qualified service account name.  (e.g. `["projects/-/serviceAccounts/delegate-svc-account@project-id.iam.gserviceaccount.com"]`)
  final pulumi.Input<List<String>?>? delegates,

  /// Lifetime of the impersonated token (defaults to its max: `3600s`).
  final pulumi.Input<String?>? lifetime,

  /// The scopes the new credential should have (e.g. `["cloud-platform"]`)
  required final pulumi.Input<List<String>> scopes,

  /// The service account _to_ impersonate (e.g. `service_B@your-project-id.iam.gserviceaccount.com`)
  required final pulumi.Input<String> targetServiceAccount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'delegates': ?delegates,
      'lifetime': ?lifetime,
      'scopes': scopes,
      'targetServiceAccount': targetServiceAccount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      delegates: pulumi.decodeOptionalInput(
        map['delegates'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lifetime: pulumi.decodeOptionalInput(
        map['lifetime'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetServiceAccount: pulumi.decodeInput(
        map['targetServiceAccount'],
        pulumi.decodeString,
      ),
    );
  }
}
