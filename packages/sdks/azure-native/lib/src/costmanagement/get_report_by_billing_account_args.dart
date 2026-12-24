// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_costmanagement_get_report_by_billing_account_args_doc}
/// Arguments for getReportByBillingAccount.
/// {@endtemplate}
/// {@macro pulumi_costmanagement_get_report_by_billing_account_args_doc}
class const GetReportByBillingAccountArgs({
  /// BillingAccount ID
  required final pulumi.Input<String> billingAccountId,

  /// Report Name.
  required final pulumi.Input<String> reportName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'reportName': reportName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      reportName: pulumi.decodeInput(map['reportName'], pulumi.decodeString),
    );
  }
}
