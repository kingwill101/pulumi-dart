// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_online_evaluation_config_data_source_config_cloudwatch_logs.dart';

class const AgentcoreOnlineEvaluationConfigDataSourceConfig({
  /// CloudWatch logs configuration for reading agent traces. See `cloudwatchLogs` Block below.
  final pulumi.Input<
    AgentcoreOnlineEvaluationConfigDataSourceConfigCloudwatchLogs?
  >?
  cloudwatchLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchLogs':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOnlineEvaluationConfigDataSourceConfigCloudwatchLogs,
            Map<String, dynamic>
          >(cloudwatchLogs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchLogs: pulumi.decodeOptionalObjectInput(
        map['cloudwatchLogs'],
        AgentcoreOnlineEvaluationConfigDataSourceConfigCloudwatchLogs.fromMap,
      ),
    );
  }
}
