// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BqmlIterationResultResponse({
  /// [Output-only, Beta] Time taken to run the training iteration in milliseconds.
  required final pulumi.Input<String> durationMs,

  /// [Output-only, Beta] Eval loss computed on the eval data at the end of the iteration. The eval loss is used for early stopping to avoid overfitting. No eval loss if eval_split_method option is specified as no_split or auto_split with input data size less than 500 rows.
  required final pulumi.Input<double> evalLoss,

  /// [Output-only, Beta] Index of the ML training iteration, starting from zero for each training run.
  required final pulumi.Input<int> index,

  /// [Output-only, Beta] Learning rate used for this iteration, it varies for different training iterations if learn_rate_strategy option is not constant.
  required final pulumi.Input<double> learnRate,

  /// [Output-only, Beta] Training loss computed on the training data at the end of the iteration. The training loss function is defined by model type.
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
