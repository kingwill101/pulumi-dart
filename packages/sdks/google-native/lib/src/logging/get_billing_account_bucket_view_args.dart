// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_billing_account_bucket_view_args_doc}
/// Arguments for getBillingAccountBucketView.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_billing_account_bucket_view_args_doc}
class const GetBillingAccountBucketViewArgs({
  required final pulumi.Input<String> billingAccountId,
  required final pulumi.Input<String> bucketId,
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> viewId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'bucketId': bucketId,
      'location': location,
      'viewId': viewId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      viewId: pulumi.decodeInput(map['viewId'], pulumi.decodeString),
    );
  }
}
