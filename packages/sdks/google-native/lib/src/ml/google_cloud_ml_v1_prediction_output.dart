// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents results of a prediction job.
class const GoogleCloudMlV1PredictionOutput({
  /// The number of data instances which resulted in errors.
  final pulumi.Input<String?>? errorCount,

  /// Node hours used by the batch prediction job.
  final pulumi.Input<double?>? nodeHours,

  /// The output Google Cloud Storage location provided at the job creation time.
  final pulumi.Input<String?>? outputPath,

  /// The number of generated predictions.
  final pulumi.Input<String?>? predictionCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCount': ?errorCount,
      'nodeHours': ?nodeHours,
      'outputPath': ?outputPath,
      'predictionCount': ?predictionCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCount: pulumi.decodeOptionalInput(
        map['errorCount'],
        pulumi.decodeString,
      ),
      nodeHours: pulumi.decodeOptionalInput(
        map['nodeHours'],
        pulumi.decodeNumber,
      ),
      outputPath: pulumi.decodeOptionalInput(
        map['outputPath'],
        pulumi.decodeString,
      ),
      predictionCount: pulumi.decodeOptionalInput(
        map['predictionCount'],
        pulumi.decodeString,
      ),
    );
  }
}
