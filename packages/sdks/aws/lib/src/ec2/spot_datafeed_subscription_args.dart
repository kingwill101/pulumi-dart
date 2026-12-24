// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_spot_datafeed_subscription_spot_datafeed_subscription_args_doc}
/// The set of arguments for SpotDatafeedSubscription.
/// {@endtemplate}
/// {@macro pulumi_ec2_spot_datafeed_subscription_spot_datafeed_subscription_args_doc}
class const SpotDatafeedSubscriptionArgs({
  /// The Amazon S3 bucket in which to store the Spot instance data feed.
  required final pulumi.Input<String> bucket,

  /// Path of folder inside bucket to place spot pricing data.
  final pulumi.Input<String?>? prefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'prefix': ?prefix,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
