// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_online_evaluation_config_output_config_cloudwatch_config.dart';

class const AgentcoreOnlineEvaluationConfigOutputConfig({
  /// CloudWatch configuration for evaluation results. See `cloudwatchConfig` Block below.
  required final pulumi.Input<
    List<AgentcoreOnlineEvaluationConfigOutputConfigCloudwatchConfig>
  >
  cloudwatchConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudwatchConfigs':
          pulumi.Input.mapInputValue<
            List<AgentcoreOnlineEvaluationConfigOutputConfigCloudwatchConfig>,
            List<Map<String, dynamic>>
          >(
            cloudwatchConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreOnlineEvaluationConfigOutputConfigCloudwatchConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudwatchConfigs: pulumi.decodeInput(
        map['cloudwatchConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreOnlineEvaluationConfigOutputConfigCloudwatchConfig.fromMap,
        ),
      ),
    );
  }
}
