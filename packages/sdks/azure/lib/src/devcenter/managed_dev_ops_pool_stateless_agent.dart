// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_dev_ops_pool_stateless_agent_automatic_resource_prediction.dart';
import 'managed_dev_ops_pool_stateless_agent_manual_resource_prediction.dart';

class const ManagedDevOpsPoolStatelessAgent({
  /// An `automaticResourcePrediction` block as defined below.
  final pulumi.Input<
    ManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction?
  >?
  automaticResourcePrediction,

  /// A `manualResourcePrediction` block as defined below.
  ///
  /// &gt; **Note:** Exactly one of `manualResourcePrediction` or `automaticResourcePrediction` may be specified.
  final pulumi.Input<ManagedDevOpsPoolStatelessAgentManualResourcePrediction?>?
  manualResourcePrediction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'automaticResourcePrediction':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction,
            Map<String, dynamic>
          >(automaticResourcePrediction, (value) => value.toMap()),
      'manualResourcePrediction':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedDevOpsPoolStatelessAgentManualResourcePrediction,
            Map<String, dynamic>
          >(manualResourcePrediction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      automaticResourcePrediction: pulumi.decodeOptionalObjectInput(
        map['automaticResourcePrediction'],
        ManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction.fromMap,
      ),
      manualResourcePrediction: pulumi.decodeOptionalObjectInput(
        map['manualResourcePrediction'],
        ManagedDevOpsPoolStatelessAgentManualResourcePrediction.fromMap,
      ),
    );
  }
}
