// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_online_evaluator_cloud_observability_trace_scope_filter_duration.dart';
import 'ai_online_evaluator_cloud_observability_trace_scope_filter_total_token_usage.dart';

class const AiOnlineEvaluatorCloudObservabilityTraceScopeFilter({
  /// Filter on the duration of a session (in seconds).
  /// Structure is documented below.
  final pulumi.Input<
    AiOnlineEvaluatorCloudObservabilityTraceScopeFilterDuration?
  >?
  duration,

  /// Filter on the total token usage within a session.
  /// Structure is documented below.
  final pulumi.Input<
    AiOnlineEvaluatorCloudObservabilityTraceScopeFilterTotalTokenUsage?
  >?
  totalTokenUsage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'duration':
          ?pulumi.Input.mapOptionalInputValue<
            AiOnlineEvaluatorCloudObservabilityTraceScopeFilterDuration,
            Map<String, dynamic>
          >(duration, (value) => value.toMap()),
      'totalTokenUsage':
          ?pulumi.Input.mapOptionalInputValue<
            AiOnlineEvaluatorCloudObservabilityTraceScopeFilterTotalTokenUsage,
            Map<String, dynamic>
          >(totalTokenUsage, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      duration: pulumi.decodeOptionalObjectInput(
        map['duration'],
        AiOnlineEvaluatorCloudObservabilityTraceScopeFilterDuration.fromMap,
      ),
      totalTokenUsage: pulumi.decodeOptionalObjectInput(
        map['totalTokenUsage'],
        AiOnlineEvaluatorCloudObservabilityTraceScopeFilterTotalTokenUsage
            .fromMap,
      ),
    );
  }
}
