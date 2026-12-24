// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_route53_query_log_query_log_args_doc}
/// The set of arguments for QueryLog.
/// {@endtemplate}
/// {@macro pulumi_route53_query_log_query_log_args_doc}
class const QueryLogArgs({
  /// CloudWatch log group ARN to send query logs.
  required final pulumi.Input<String> cloudwatchLogGroupArn,

  /// Route53 hosted zone ID to enable query logs.
  required final pulumi.Input<String> zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogGroupArn': cloudwatchLogGroupArn,
      'zoneId': zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogGroupArn: pulumi.decodeInput(
        map['cloudwatchLogGroupArn'],
        pulumi.decodeString,
      ),
      zoneId: pulumi.decodeInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
