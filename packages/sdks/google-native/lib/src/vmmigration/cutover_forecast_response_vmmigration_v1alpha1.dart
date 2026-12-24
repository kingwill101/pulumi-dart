// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// CutoverForecast holds information about future CutoverJobs of a MigratingVm.
class const CutoverForecastResponseVmmigrationV1alpha1({
  /// Estimation of the CutoverJob duration.
  required final pulumi.Input<String> estimatedCutoverJobDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'estimatedCutoverJobDuration': estimatedCutoverJobDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      estimatedCutoverJobDuration: pulumi.decodeInput(
        map['estimatedCutoverJobDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
