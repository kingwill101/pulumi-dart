// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_get_billing_service_account_get_billing_service_account_args_doc}
/// Arguments for getBillingServiceAccount.
/// {@endtemplate}
/// {@macro pulumi_index_get_billing_service_account_get_billing_service_account_args_doc}
class const GetBillingServiceAccountArgs({
  /// ID of the AWS billing service account.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
