// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The stand-by agent scheme is determined based on historical demand.
class const AutomaticResourcePredictionsProfileResponse({
  /// Determines how the stand-by scheme should be provided.
  /// Expected value is 'Automatic'.
  required final pulumi.Input<String> kind,

  /// Determines the balance between cost and performance.
  final pulumi.Input<String?>? predictionPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'predictionPreference': ?predictionPreference,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      predictionPreference: pulumi.decodeOptionalInput(
        map['predictionPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
