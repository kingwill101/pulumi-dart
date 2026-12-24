// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'agentcore_online_evaluation_config_rule_filter.dart';
import 'agentcore_online_evaluation_config_rule_sampling_config.dart';
import 'agentcore_online_evaluation_config_rule_session_config.dart';

class const AgentcoreOnlineEvaluationConfigRule({
  /// List of filters determining which agent traces to evaluate. Maximum 5. See `filter` Block below.
  final pulumi.Input<List<AgentcoreOnlineEvaluationConfigRuleFilter>?>? filters,

  /// Sampling configuration determining what percentage of agent traces to evaluate. See `samplingConfig` Block below.
  required final pulumi.Input<AgentcoreOnlineEvaluationConfigRuleSamplingConfig>
  samplingConfig,

  /// Session configuration defining timeout settings for detecting when agent sessions are complete. See `sessionConfig` Block below.
  final pulumi.Input<AgentcoreOnlineEvaluationConfigRuleSessionConfig?>?
  sessionConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AgentcoreOnlineEvaluationConfigRuleFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  AgentcoreOnlineEvaluationConfigRuleFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'samplingConfig':
          pulumi.Input.mapInputValue<
            AgentcoreOnlineEvaluationConfigRuleSamplingConfig,
            Map<String, dynamic>
          >(samplingConfig, (value) => value.toMap()),
      'sessionConfig':
          ?pulumi.Input.mapOptionalInputValue<
            AgentcoreOnlineEvaluationConfigRuleSessionConfig,
            Map<String, dynamic>
          >(sessionConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          AgentcoreOnlineEvaluationConfigRuleFilter.fromMap,
        ),
      ),
      samplingConfig: pulumi.decodeObjectInput(
        map['samplingConfig'],
        AgentcoreOnlineEvaluationConfigRuleSamplingConfig.fromMap,
      ),
      sessionConfig: pulumi.decodeOptionalObjectInput(
        map['sessionConfig'],
        AgentcoreOnlineEvaluationConfigRuleSessionConfig.fromMap,
      ),
    );
  }
}
