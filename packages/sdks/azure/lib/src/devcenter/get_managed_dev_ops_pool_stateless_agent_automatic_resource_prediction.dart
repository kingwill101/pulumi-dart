// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolStatelessAgentAutomaticResourcePrediction({
  /// The desired balance between cost and performance.
  required final pulumi.Input<String> predictionPreference,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'predictionPreference': predictionPreference};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      predictionPreference: pulumi.decodeInput(
        map['predictionPreference'],
        pulumi.decodeString,
      ),
    );
  }
}
