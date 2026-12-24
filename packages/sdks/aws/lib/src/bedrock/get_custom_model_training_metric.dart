// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetCustomModelTrainingMetric({
  /// Loss metric associated with the customization job.
  required final pulumi.Input<double> trainingLoss,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'trainingLoss': trainingLoss};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      trainingLoss: pulumi.decodeInput(
        map['trainingLoss'],
        pulumi.decodeNumber,
      ),
    );
  }
}
