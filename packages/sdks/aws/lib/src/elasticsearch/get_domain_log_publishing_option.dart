// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDomainLogPublishingOption({
  /// The CloudWatch Log Group where the logs are published.
  required final pulumi.Input<String> cloudwatchLogGroupArn,

  /// Whether node to node encryption is enabled.
  required final pulumi.Input<bool> enabled,

  /// The type of Elasticsearch log being published.
  required final pulumi.Input<String> logType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogGroupArn': cloudwatchLogGroupArn,
      'enabled': enabled,
      'logType': logType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogGroupArn: pulumi.decodeInput(
        map['cloudwatchLogGroupArn'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      logType: pulumi.decodeInput(map['logType'], pulumi.decodeString),
    );
  }
}
