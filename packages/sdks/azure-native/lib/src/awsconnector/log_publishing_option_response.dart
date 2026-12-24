// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of LogPublishingOption
class const LogPublishingOptionResponse({
  /// &lt;p&gt;The Amazon Resource Name (ARN) of the CloudWatch Logs group to publish logs to.&lt;/p&gt;
  final pulumi.Input<String?>? cloudWatchLogsLogGroupArn,

  /// &lt;p&gt;Whether the log should be published.&lt;/p&gt;
  final pulumi.Input<bool?>? enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudWatchLogsLogGroupArn': ?cloudWatchLogsLogGroupArn,
      'enabled': ?enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudWatchLogsLogGroupArn: pulumi.decodeOptionalInput(
        map['cloudWatchLogsLogGroupArn'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
