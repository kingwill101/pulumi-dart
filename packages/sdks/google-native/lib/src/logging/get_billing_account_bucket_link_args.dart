// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_logging_v2_get_billing_account_bucket_link_args_doc}
/// Arguments for getBillingAccountBucketLink.
/// {@endtemplate}
/// {@macro pulumi_logging_v2_get_billing_account_bucket_link_args_doc}
class const GetBillingAccountBucketLinkArgs({
  required final pulumi.Input<String> billingAccountId,
  required final pulumi.Input<String> bucketId,
  required final pulumi.Input<String> linkId,
  required final pulumi.Input<String> location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'billingAccountId': billingAccountId,
      'bucketId': bucketId,
      'linkId': linkId,
      'location': location,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      billingAccountId: pulumi.decodeInput(
        map['billingAccountId'],
        pulumi.decodeString,
      ),
      bucketId: pulumi.decodeInput(map['bucketId'], pulumi.decodeString),
      linkId: pulumi.decodeInput(map['linkId'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
    );
  }
}
