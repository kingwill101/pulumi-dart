// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
