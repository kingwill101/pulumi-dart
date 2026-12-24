// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IterationResultResponse({
  /// Time taken to run the iteration in milliseconds.
  required final pulumi.Input<String> durationMs,

  /// Loss computed on the eval data at the end of iteration.
  required final pulumi.Input<double> evalLoss,

  /// Index of the iteration, 0 based.
  required final pulumi.Input<int> index,

  /// Learn rate used for this iteration.
  required final pulumi.Input<double> learnRate,

  /// Loss computed on the training data at the end of iteration.
  required final pulumi.Input<double> trainingLoss,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'durationMs': durationMs,
      'evalLoss': evalLoss,
      'index': index,
      'learnRate': learnRate,
      'trainingLoss': trainingLoss,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      durationMs: pulumi.decodeInput(map['durationMs'], pulumi.decodeString),
      evalLoss: pulumi.decodeInput(map['evalLoss'], pulumi.decodeNumber),
      index: pulumi.decodeInput(map['index'], pulumi.decodeInt),
      learnRate: pulumi.decodeInput(map['learnRate'], pulumi.decodeNumber),
      trainingLoss: pulumi.decodeInput(
        map['trainingLoss'],
        pulumi.decodeNumber,
      ),
    );
  }
}
