// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Represents results of a prediction job.
class const GoogleCloudMlV1PredictionOutputResponse({
  /// The number of data instances which resulted in errors.
  required final pulumi.Input<String> errorCount,

  /// Node hours used by the batch prediction job.
  required final pulumi.Input<double> nodeHours,

  /// The output Google Cloud Storage location provided at the job creation time.
  required final pulumi.Input<String> outputPath,

  /// The number of generated predictions.
  required final pulumi.Input<String> predictionCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'errorCount': errorCount,
      'nodeHours': nodeHours,
      'outputPath': outputPath,
      'predictionCount': predictionCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      errorCount: pulumi.decodeInput(map['errorCount'], pulumi.decodeString),
      nodeHours: pulumi.decodeInput(map['nodeHours'], pulumi.decodeNumber),
      outputPath: pulumi.decodeInput(map['outputPath'], pulumi.decodeString),
      predictionCount: pulumi.decodeInput(
        map['predictionCount'],
        pulumi.decodeString,
      ),
    );
  }
}
