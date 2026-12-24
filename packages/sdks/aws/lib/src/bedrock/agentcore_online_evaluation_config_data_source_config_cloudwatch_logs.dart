// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentcoreOnlineEvaluationConfigDataSourceConfigCloudwatchLogs({
  /// List of CloudWatch log group names to monitor for agent traces. Maximum 5.
  required final pulumi.Input<List<String>> logGroupNames,

  /// List of service names to filter traces within the specified log groups.
  required final pulumi.Input<List<String>> serviceNames,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logGroupNames': logGroupNames,
      'serviceNames': serviceNames,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logGroupNames: pulumi.decodeInput(
        map['logGroupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceNames: pulumi.decodeInput(
        map['serviceNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
