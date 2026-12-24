// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_bucket_request_payment_configuration_v2_bucket_request_payment_configuration_v2_args_doc}
/// The set of arguments for BucketRequestPaymentConfigurationV2.
/// {@endtemplate}
/// {@macro pulumi_s3_bucket_request_payment_configuration_v2_bucket_request_payment_configuration_v2_args_doc}
class const BucketRequestPaymentConfigurationV2Args({
  /// Name of the bucket.
  required final pulumi.Input<String> bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Who pays for the download and request fees. Valid values: `BucketOwner`, `Requester`.
  required final pulumi.Input<String> payer,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'payer': payer,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      payer: pulumi.decodeInput(map['payer'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
