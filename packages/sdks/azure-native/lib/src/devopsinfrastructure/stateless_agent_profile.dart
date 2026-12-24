import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_resource_predictions_profile.dart';
import 'manual_resource_predictions_profile.dart';

/// Stateless profile meaning that the machines will be cleaned up after running a job.
class const StatelessAgentProfile({
  /// Discriminator property for AgentProfile.
  /// Expected value is 'Stateless'.
  required final pulumi.Input<String> kind,

  /// Defines pool buffer/stand-by agents.
  final pulumi.Input<dynamic>? resourcePredictions,

  /// Defines how the pool buffer/stand-by agents is provided.
  final pulumi.Input<dynamic>? resourcePredictionsProfile,
}) {
  /// Typed view of [resourcePredictionsProfile].
  pulumi.Output<StatelessAgentProfileResourcePredictionsProfileUnion?>?
  get resourcePredictionsProfileValue => switch (resourcePredictionsProfile) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        StatelessAgentProfileResourcePredictionsProfileUnion?
      >(
        input,
        (value) => value == null
            ? null
            : StatelessAgentProfileResourcePredictionsProfileUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'resourcePredictions': ?resourcePredictions,
      'resourcePredictionsProfile': ?resourcePredictionsProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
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
sealed class StatelessAgentProfileResourcePredictionsProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatelessAgentProfileResourcePredictionsProfileUnion item => item,
    AutomaticResourcePredictionsProfile item =>
      StatelessAgentProfileResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfile(
        item,
      ),
    ManualResourcePredictionsProfile item =>
      StatelessAgentProfileResourcePredictionsProfileUnionAsManualResourcePredictionsProfile(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatelessAgentProfileResourcePredictionsProfileUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatelessAgentProfileResourcePredictionsProfileUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Automatic' =>
      StatelessAgentProfileResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfile(
        AutomaticResourcePredictionsProfile.fromMap(map),
      ),
    'Manual' =>
      StatelessAgentProfileResourcePredictionsProfileUnionAsManualResourcePredictionsProfile(
        ManualResourcePredictionsProfile.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatelessAgentProfileResourcePredictionsProfileUnion discriminator',
    ),
  };
}

final class const StatelessAgentProfileResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfile(
  final AutomaticResourcePredictionsProfile value,
) extends StatelessAgentProfileResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Automatic', ...value.toMap()};
}

final class const StatelessAgentProfileResourcePredictionsProfileUnionAsManualResourcePredictionsProfile(
  final ManualResourcePredictionsProfile value,
) extends StatelessAgentProfileResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Manual', ...value.toMap()};
}
