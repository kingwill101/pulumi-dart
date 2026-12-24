// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_billing_account_sink_args_doc}
/// Arguments for getBillingAccountSink.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_billing_account_sink_args_doc}
class const GetBillingAccountSinkArgs({
  required final pulumi.Input<String> billingAccountId,
  required final pulumi.Input<String> sinkId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'sinkId': sinkId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      sinkId: pulumi.decodeInput(map['sinkId'], pulumi.decodeString),
    );
  }
}
