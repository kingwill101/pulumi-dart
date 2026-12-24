// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiTrainingPipelineInputDataConfigStratifiedSplit({
  /// The key is a name of one of the Dataset's data columns.
  required final pulumi.Input<String> key,

  /// The fraction of the input data that is to be used to evaluate the Model.
  final pulumi.Input<double?>? testFraction,

  /// The fraction of the input data that is to be used to train the Model.
  final pulumi.Input<double?>? trainingFraction,

  /// The fraction of the input data that is to be used to validate the Model.
  final pulumi.Input<double?>? validationFraction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'key': key,
      'testFraction': ?testFraction,
      'trainingFraction': ?trainingFraction,
      'validationFraction': ?validationFraction,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      testFraction: pulumi.decodeOptionalInput(
        map['testFraction'],
        pulumi.decodeNumber,
      ),
      trainingFraction: pulumi.decodeOptionalInput(
        map['trainingFraction'],
        pulumi.decodeNumber,
      ),
      validationFraction: pulumi.decodeOptionalInput(
        map['validationFraction'],
        pulumi.decodeNumber,
      ),
    );
  }
}
