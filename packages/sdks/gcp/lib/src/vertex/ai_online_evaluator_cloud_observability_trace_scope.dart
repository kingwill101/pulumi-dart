// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_online_evaluator_cloud_observability_trace_scope_filter.dart';

class const AiOnlineEvaluatorCloudObservabilityTraceScope({
  /// A list of predicates to filter traces. Multiple predicates are
  /// combined using AND. The maximum number of predicates is 10.
  /// Structure is documented below.
  final pulumi.Input<
    List<AiOnlineEvaluatorCloudObservabilityTraceScopeFilter>?
  >?
  filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiOnlineEvaluatorCloudObservabilityTraceScopeFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  AiOnlineEvaluatorCloudObservabilityTraceScopeFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          AiOnlineEvaluatorCloudObservabilityTraceScopeFilter.fromMap,
        ),
      ),
    );
  }
}
