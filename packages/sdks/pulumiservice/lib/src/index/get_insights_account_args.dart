// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_insights_account_args_doc}
/// Arguments for getInsightsAccount.
/// {@endtemplate}
/// {@macro pulumi_index_get_insights_account_args_doc}
class const GetInsightsAccountArgs({
  required final pulumi.Input<String> accountName,
  required final pulumi.Input<String> organizationName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'organizationName': organizationName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      organizationName: pulumi.decodeInput(
        map['organizationName'],
        pulumi.decodeString,
      ),
    );
  }
}
