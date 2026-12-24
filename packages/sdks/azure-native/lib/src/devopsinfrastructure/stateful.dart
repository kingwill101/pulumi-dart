import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_resource_predictions_profile.dart';
import 'manual_resource_predictions_profile.dart';

/// Stateful profile meaning that the machines will be returned to the pool after running a job.
class const Stateful({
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
  /// Typed view of [resourcePredictionsProfile].
  pulumi.Output<StatefulResourcePredictionsProfileUnion?>?
  get resourcePredictionsProfileValue => switch (resourcePredictionsProfile) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<StatefulResourcePredictionsProfileUnion?>(
        input,
        (value) => value == null
            ? null
            : StatefulResourcePredictionsProfileUnion.fromValue(value),
      ),
  };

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

/// Typed variants selected by the 'kind' wire property.
sealed class StatefulResourcePredictionsProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatefulResourcePredictionsProfileUnion item => item,
    AutomaticResourcePredictionsProfile item =>
      StatefulResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfile(
        item,
      ),
    ManualResourcePredictionsProfile item =>
      StatefulResourcePredictionsProfileUnionAsManualResourcePredictionsProfile(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatefulResourcePredictionsProfileUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatefulResourcePredictionsProfileUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Automatic' =>
      StatefulResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfile(
        AutomaticResourcePredictionsProfile.fromMap(map),
      ),
    'Manual' =>
      StatefulResourcePredictionsProfileUnionAsManualResourcePredictionsProfile(
        ManualResourcePredictionsProfile.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatefulResourcePredictionsProfileUnion discriminator',
    ),
  };
}

final class const StatefulResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfile(
  final AutomaticResourcePredictionsProfile value,
) extends StatefulResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Automatic', ...value.toMap()};
}

final class const StatefulResourcePredictionsProfileUnionAsManualResourcePredictionsProfile(
  final ManualResourcePredictionsProfile value,
) extends StatefulResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Manual', ...value.toMap()};
}
