// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_serviceaccount_get_account_get_account_args_doc}
/// Arguments for getAccount.
/// {@endtemplate}
/// {@macro pulumi_serviceaccount_get_account_get_account_args_doc}
class const GetAccountArgs({
  /// The Google service account ID. This must be one of:
  ///
  /// * The name of the service account within the project (e.g. `my-service`)
  ///
  /// * The fully-qualified path to a service account resource (e.g.
  /// `projects/my-project/serviceAccounts/...`)
  ///
  /// * The email address of the service account (e.g.
  /// `my-service@my-project.iam.gserviceaccount.com`)
  required final pulumi.Input<String> accountId,

  /// The ID of the project that the service account is present in.
  /// Defaults to the provider project configuration.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'project': ?project};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
