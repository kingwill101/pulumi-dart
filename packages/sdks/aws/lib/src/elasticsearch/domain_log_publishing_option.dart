// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainLogPublishingOption({
  /// ARN of the CloudWatch log group to which log needs to be published.
  required final pulumi.Input<String> cloudwatchLogGroupArn,

  /// Whether given log publishing option is enabled or not.
  final pulumi.Input<bool?>? enabled,

  /// Type of Elasticsearch log. Valid values: `INDEX_SLOW_LOGS`, `SEARCH_SLOW_LOGS`, `ES_APPLICATION_LOGS`, `AUDIT_LOGS`.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogGroupArn': cloudwatchLogGroupArn,
      'enabled': ?enabled,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogGroupArn: pulumi.decodeInput(
        map['cloudwatchLogGroupArn'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
