// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_account_alias_account_alias_args_doc}
/// The set of arguments for AccountAlias.
/// {@endtemplate}
/// {@macro pulumi_iam_account_alias_account_alias_args_doc}
class const AccountAliasArgs({
  /// The account alias
  required final pulumi.Input<String> accountAlias,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'accountAlias': accountAlias};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountAlias: pulumi.decodeInput(
        map['accountAlias'],
        pulumi.decodeString,
      ),
    );
  }
}
