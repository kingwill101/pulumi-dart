// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TopicRuleErrorActionCloudwatchMetric({
  /// The CloudWatch metric name.
  required final pulumi.Input<String> metricName,

  /// The CloudWatch metric namespace name.
  required final pulumi.Input<String> metricNamespace,

  /// An optional Unix timestamp (http://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/cloudwatch_concepts.html#about_timestamp).
  final pulumi.Input<String?>? metricTimestamp,

  /// The metric unit (supported units can be found here: http://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/cloudwatch_concepts.html#Unit)
  required final pulumi.Input<String> metricUnit,

  /// The CloudWatch metric value.
  required final pulumi.Input<String> metricValue,

  /// The IAM role ARN that allows access to the CloudWatch metric.
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricName': metricName,
      'metricNamespace': metricNamespace,
      'metricTimestamp': ?metricTimestamp,
      'metricUnit': metricUnit,
      'metricValue': metricValue,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricName: pulumi.decodeInput(map['metricName'], pulumi.decodeString),
      metricNamespace: pulumi.decodeInput(
        map['metricNamespace'],
        pulumi.decodeString,
      ),
      metricTimestamp: pulumi.decodeOptionalInput(
        map['metricTimestamp'],
        pulumi.decodeString,
      ),
      metricUnit: pulumi.decodeInput(map['metricUnit'], pulumi.decodeString),
      metricValue: pulumi.decodeInput(map['metricValue'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
