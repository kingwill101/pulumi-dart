// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BucketRequestPaymentConfigurationV2 resources.
class const BucketRequestPaymentConfigurationV2State({
  /// Name of the bucket.
  final pulumi.Input<String?>? bucket,

  /// Account ID of the expected bucket owner.
  final pulumi.Input<String?>? expectedBucketOwner,

  /// Who pays for the download and request fees. Valid values: `BucketOwner`, `Requester`.
  final pulumi.Input<String?>? payer,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': ?bucket,
      'expectedBucketOwner': ?expectedBucketOwner,
      'payer': ?payer,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeOptionalInput(map['bucket'], pulumi.decodeString),
      expectedBucketOwner: pulumi.decodeOptionalInput(
        map['expectedBucketOwner'],
        pulumi.decodeString,
      ),
      payer: pulumi.decodeOptionalInput(map['payer'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
