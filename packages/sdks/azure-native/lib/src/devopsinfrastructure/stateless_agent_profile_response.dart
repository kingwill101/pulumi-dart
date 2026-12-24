import 'package:pulumi/pulumi.dart' as pulumi;

import 'automatic_resource_predictions_profile_response.dart';
import 'manual_resource_predictions_profile_response.dart';

/// Stateless profile meaning that the machines will be cleaned up after running a job.
class const StatelessAgentProfileResponse({
  /// Discriminator property for AgentProfile.
  /// Expected value is 'Stateless'.
  required final pulumi.Input<String> kind,

  /// Defines pool buffer/stand-by agents.
  final pulumi.Input<dynamic>? resourcePredictions,

  /// Defines how the pool buffer/stand-by agents is provided.
  final pulumi.Input<dynamic>? resourcePredictionsProfile,
}) {
  /// Typed view of [resourcePredictionsProfile].
  pulumi.Output<StatelessAgentProfileResponseResourcePredictionsProfileUnion?>?
  get resourcePredictionsProfileValue => switch (resourcePredictionsProfile) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        StatelessAgentProfileResponseResourcePredictionsProfileUnion?
      >(
        input,
        (value) => value == null
            ? null
            : StatelessAgentProfileResponseResourcePredictionsProfileUnion.fromValue(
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
sealed class StatelessAgentProfileResponseResourcePredictionsProfileUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    StatelessAgentProfileResponseResourcePredictionsProfileUnion item => item,
    AutomaticResourcePredictionsProfileResponse item =>
      StatelessAgentProfileResponseResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfileResponse(
        item,
      ),
    ManualResourcePredictionsProfileResponse item =>
      StatelessAgentProfileResponseResourcePredictionsProfileUnionAsManualResourcePredictionsProfileResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      StatelessAgentProfileResponseResourcePredictionsProfileUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid StatelessAgentProfileResponseResourcePredictionsProfileUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['kind']) {
    'Automatic' =>
      StatelessAgentProfileResponseResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfileResponse(
        AutomaticResourcePredictionsProfileResponse.fromMap(map),
      ),
    'Manual' =>
      StatelessAgentProfileResponseResourcePredictionsProfileUnionAsManualResourcePredictionsProfileResponse(
        ManualResourcePredictionsProfileResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown StatelessAgentProfileResponseResourcePredictionsProfileUnion discriminator',
    ),
  };
}

final class const StatelessAgentProfileResponseResourcePredictionsProfileUnionAsAutomaticResourcePredictionsProfileResponse(
  final AutomaticResourcePredictionsProfileResponse value,
) extends StatelessAgentProfileResponseResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Automatic', ...value.toMap()};
}

final class const StatelessAgentProfileResponseResourcePredictionsProfileUnionAsManualResourcePredictionsProfileResponse(
  final ManualResourcePredictionsProfileResponse value,
) extends StatelessAgentProfileResponseResourcePredictionsProfileUnion {
  @override
  Map<String, dynamic> toMap() => {'kind': 'Manual', ...value.toMap()};
}
