// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_app_spec_service_autoscaling_metrics.dart';

class const GetAppSpecServiceAutoscaling({
  /// The maximum amount of instances for this component. Must be more than min_instance_count.
  required final pulumi.Input<int> maxInstanceCount,

  /// The metrics that the component is scaled on.
  required final pulumi.Input<GetAppSpecServiceAutoscalingMetrics> metrics,

  /// The minimum amount of instances for this component. Must be less than max_instance_count.
  required final pulumi.Input<int> minInstanceCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxInstanceCount': maxInstanceCount,
      'metrics':
          pulumi.Input.mapInputValue<
            GetAppSpecServiceAutoscalingMetrics,
            Map<String, dynamic>
          >(metrics, (value) => value.toMap()),
      'minInstanceCount': minInstanceCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxInstanceCount: pulumi.decodeInput(
        map['maxInstanceCount'],
        pulumi.decodeInt,
      ),
      metrics: pulumi.decodeObjectInput(
        map['metrics'],
        GetAppSpecServiceAutoscalingMetrics.fromMap,
      ),
      minInstanceCount: pulumi.decodeInput(
        map['minInstanceCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
