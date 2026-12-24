// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Stateful profile meaning that the machines will be returned to the pool after running a job.
class const StatefulResponse({
  /// How long should the machine be kept around after it ran a workload when there are no stand-by agents. The maximum is one week.
  final pulumi.Input<String?>? gracePeriodTimeSpan,

  /// Discriminator property for AgentProfile.
  /// Expected value is 'Stateful'.
  required final pulumi.Input<String> kind,

  /// How long should stateful machines be kept around. The maximum is one week.
  final pulumi.Input<String?>? maxAgentLifetime,

  /// Defines pool buffer/stand-by agents.
  final pulumi.Input<dynamic>? resourcePredictions,

  /// Defines how the pool buffer/stand-by agents is provided.
  final pulumi.Input<dynamic>? resourcePredictionsProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'gracePeriodTimeSpan': ?gracePeriodTimeSpan,
      'kind': kind,
      'maxAgentLifetime': ?maxAgentLifetime,
      'resourcePredictions': ?resourcePredictions,
      'resourcePredictionsProfile': ?resourcePredictionsProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      gracePeriodTimeSpan: pulumi.decodeOptionalInput(
        map['gracePeriodTimeSpan'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      maxAgentLifetime: pulumi.decodeOptionalInput(
        map['maxAgentLifetime'],
        pulumi.decodeString,
      ),
      resourcePredictions: pulumi.decodeOptionalInput(
        map['resourcePredictions'],
        (value) => value,
      ),
      resourcePredictionsProfile: pulumi.decodeOptionalInput(
        map['resourcePredictionsProfile'],
        (value) => value,
      ),
    );
  }
}
