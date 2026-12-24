// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering QueryLog resources.
class const QueryLogState({
  /// ARN of the Query Logging Config.
  final pulumi.Input<String?>? arn,

  /// CloudWatch log group ARN to send query logs.
  final pulumi.Input<String?>? cloudwatchLogGroupArn,

  /// Route53 hosted zone ID to enable query logs.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloudwatchLogGroupArn': ?cloudwatchLogGroupArn,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloudwatchLogGroupArn: pulumi.decodeOptionalInput(
        map['cloudwatchLogGroupArn'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
