// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering UsageLimit resources.
class const UsageLimitState({
  /// The limit amount. If time-based, this amount is in Redshift Processing Units (RPU) consumed per hour. If data-based, this amount is in terabytes (TB) of data transferred between Regions in cross-account sharing. The value must be a positive number.
  final pulumi.Input<int?>? amount,

  /// ARN of the Redshift Serverless Usage Limit.
  final pulumi.Input<String?>? arn,

  /// The action that Amazon Redshift Serverless takes when the limit is reached. Valid values are `log`, `emit-metric`, and `deactivate`. The default is `log`.
  final pulumi.Input<String?>? breachAction,

  /// The time period that the amount applies to. A weekly period begins on Sunday. Valid values are `daily`, `weekly`, and `monthly`. The default is `monthly`.
  final pulumi.Input<String?>? period,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the Amazon Redshift Serverless resource to create the usage limit for.
  final pulumi.Input<String?>? resourceArn,

  /// The type of Amazon Redshift Serverless usage to create a usage limit for. Valid values are `serverless-compute` or `cross-region-datasharing`.
  final pulumi.Input<String?>? usageType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amount': ?amount,
      'arn': ?arn,
      'breachAction': ?breachAction,
      'period': ?period,
      'region': ?region,
      'resourceArn': ?resourceArn,
      'usageType': ?usageType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amount: pulumi.decodeOptionalInput(map['amount'], pulumi.decodeInt),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      breachAction: pulumi.decodeOptionalInput(
        map['breachAction'],
        pulumi.decodeString,
      ),
      period: pulumi.decodeOptionalInput(map['period'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceArn: pulumi.decodeOptionalInput(
        map['resourceArn'],
        pulumi.decodeString,
      ),
      usageType: pulumi.decodeOptionalInput(
        map['usageType'],
        pulumi.decodeString,
      ),
    );
  }
}
