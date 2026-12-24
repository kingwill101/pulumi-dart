// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_managed_dev_ops_pool_stateless_agent_automatic_resource_prediction.dart';
import 'get_managed_dev_ops_pool_stateless_agent_manual_resource_prediction.dart';

class const GetManagedDevOpsPoolStatelessAgent({
  /// An `automaticResourcePrediction` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction>
  >
  automaticResourcePredictions,

  /// A `manualResourcePrediction` block as defined below.
  required final pulumi.Input<
    List<GetManagedDevOpsPoolStatelessAgentManualResourcePrediction>
  >
  manualResourcePredictions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticResourcePredictions':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction>,
            List<Map<String, dynamic>>
          >(
            automaticResourcePredictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'manualResourcePredictions':
          pulumi.Input.mapInputValue<
            List<GetManagedDevOpsPoolStatelessAgentManualResourcePrediction>,
            List<Map<String, dynamic>>
          >(
            manualResourcePredictions,
            (value) =>
                pulumi.Input.encodeList<
                  GetManagedDevOpsPoolStatelessAgentManualResourcePrediction,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticResourcePredictions: pulumi.decodeInput(
        map['automaticResourcePredictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction.fromMap,
        ),
      ),
      manualResourcePredictions: pulumi.decodeInput(
        map['manualResourcePredictions'],
        (value) => pulumi.decodeObjectList(
          value,
          GetManagedDevOpsPoolStatelessAgentManualResourcePrediction.fromMap,
        ),
      ),
    );
  }
}
