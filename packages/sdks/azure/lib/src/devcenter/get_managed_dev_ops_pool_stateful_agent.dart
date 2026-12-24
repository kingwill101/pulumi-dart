// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_stateful_agent_automatic_resource_prediction.dart';
import 'get_managed_dev_ops_pool_stateful_agent_manual_resource_prediction.dart';

class const GetManagedDevOpsPoolStatefulAgent({
  /// An `automaticResourcePrediction` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolStatefulAgentAutomaticResourcePrediction>
  >
  automaticResourcePredictions,

  /// The amount of time an agent in a `stateful` pool waits for new jobs before shutting down after all current and queued jobs are complete.
  required final pulumi.Input<String> gracePeriodTimeSpan,

  /// A `manualResourcePrediction` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolStatefulAgentManualResourcePrediction>
  >
  manualResourcePredictions,

  /// The maximum duration an agent in a `stateful` pool can run before it is shut down and discarded.
  required final pulumi.Input<String> maximumAgentLifetime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticResourcePredictions':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolStatefulAgentAutomaticResourcePrediction>,
            List<Map<String, dynamic>>
          >(
            automaticResourcePredictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentAutomaticResourcePrediction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'gracePeriodTimeSpan': gracePeriodTimeSpan,
      'manualResourcePredictions':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolStatefulAgentManualResourcePrediction>,
            List<Map<String, dynamic>>
          >(
            manualResourcePredictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatefulAgentManualResourcePrediction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'maximumAgentLifetime': maximumAgentLifetime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticResourcePredictions: pulumi.decodeInput(
        map['automaticResourcePredictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentAutomaticResourcePrediction.fromMap,
        ),
      ),
      gracePeriodTimeSpan: pulumi.decodeInput(
        map['gracePeriodTimeSpan'],
        pulumi.decodeString,
      ),
      manualResourcePredictions: pulumi.decodeInput(
        map['manualResourcePredictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatefulAgentManualResourcePrediction.fromMap,
        ),
      ),
      maximumAgentLifetime: pulumi.decodeInput(
        map['maximumAgentLifetime'],
        pulumi.decodeString,
      ),
    );
  }
}
