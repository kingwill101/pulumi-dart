import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_resource_predictions_profile_response.dart';
import 'manual_resource_predictions_profile_response.dart';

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
  /// Typed view of [resourcePredictionsProfile].
  pulumi.Output<StatefulResponseResourcePredictionsProfileUnion?>?
  get resourcePredictionsProfileValue => switch (resourcePredictionsProfile) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<StatefulResponseResourcePredictionsProfileUnion?>(
        input,
        (value) => value == null
            ? null
            : StatefulResponseResourcePredictionsProfileUnion.fromValue(value),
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
sealed class StatefulResponseResourcePredictionsProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatefulResponseResourcePredictionsProfileUnion item => item,
    AutomaticResourcePredictionsProfileResponse item =>
      StatefulResponseResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfileResponse(
        item,
      ),
    ManualResourcePredictionsProfileResponse item =>
      StatefulResponseResourcePredictionsProfileUnionAsManualResourcePredictionsProfileResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatefulResponseResourcePredictionsProfileUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatefulResponseResourcePredictionsProfileUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Automatic' =>
      StatefulResponseResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfileResponse(
        AutomaticResourcePredictionsProfileResponse.fromMap(map),
      ),
    'Manual' =>
      StatefulResponseResourcePredictionsProfileUnionAsManualResourcePredictionsProfileResponse(
        ManualResourcePredictionsProfileResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatefulResponseResourcePredictionsProfileUnion discriminator',
    ),
  };
}

final class const StatefulResponseResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfileResponse(
  final AutomaticResourcePredictionsProfileResponse value,
) extends StatefulResponseResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Automatic', ...value.toMap()};
}

final class const StatefulResponseResourcePredictionsProfileUnionAsManualResourcePredictionsProfileResponse(
  final ManualResourcePredictionsProfileResponse value,
) extends StatefulResponseResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Manual', ...value.toMap()};
}
