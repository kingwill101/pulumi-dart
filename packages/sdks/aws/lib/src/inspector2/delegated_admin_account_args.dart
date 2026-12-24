// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_inspector2_delegated_admin_account_delegated_admin_account_args_doc}
/// The set of arguments for DelegatedAdminAccount.
/// {@endtemplate}
/// {@macro pulumi_inspector2_delegated_admin_account_delegated_admin_account_args_doc}
class const DelegatedAdminAccountArgs({
  /// Account to enable as delegated admin account.
  required final pulumi.Input<String> accountId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountId': accountId, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
