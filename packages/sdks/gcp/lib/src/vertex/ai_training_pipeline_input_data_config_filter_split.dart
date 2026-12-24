// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineInputDataConfigFilterSplit({
  /// A filter on DataItems of the Dataset for test set.
  required final pulumi.Input<String> testFilter,

  /// A filter on DataItems of the Dataset for training set.
  required final pulumi.Input<String> trainingFilter,

  /// A filter on DataItems of the Dataset for validation set.
  required final pulumi.Input<String> validationFilter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'testFilter': testFilter,
      'trainingFilter': trainingFilter,
      'validationFilter': validationFilter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      testFilter: pulumi.decodeInput(map['testFilter'], pulumi.decodeString),
      trainingFilter: pulumi.decodeInput(
        map['trainingFilter'],
        pulumi.decodeString,
      ),
      validationFilter: pulumi.decodeInput(
        map['validationFilter'],
        pulumi.decodeString,
      ),
    );
  }
}
