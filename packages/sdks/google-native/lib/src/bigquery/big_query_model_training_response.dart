// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BigQueryModelTrainingResponse({
  /// [Output-only, Beta] Index of current ML training iteration. Updated during create model query job to show job progress.
  required final pulumi.Input<int> currentIteration,

  /// [Output-only, Beta] Expected number of iterations for the create model query job specified as num_iterations in the input query. The actual total number of iterations may be less than this number due to early stop.
  required final pulumi.Input<String> expectedTotalIterations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'currentIteration': currentIteration,
      'expectedTotalIterations': expectedTotalIterations,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      currentIteration: pulumi.decodeInput(
        map['currentIteration'],
        pulumi.decodeInt,
      ),
      expectedTotalIterations: pulumi.decodeInput(
        map['expectedTotalIterations'],
        pulumi.decodeString,
      ),
    );
  }
}
