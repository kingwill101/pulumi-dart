// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction({
  /// Specifies the desired balance between cost and performance. Possible values are `MostCostEffective`, `MoreCostEffective`, `Balanced`, `MorePerformance`, and `BestPerformance`. Defaults to `Balanced`.
  final pulumi.Input<String?>? predictionPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'predictionPreference': ?predictionPreference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predictionPreference: pulumi.decodeOptionalInput(
        map['predictionPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
