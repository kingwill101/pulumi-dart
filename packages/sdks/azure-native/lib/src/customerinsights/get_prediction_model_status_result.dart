// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getPredictionModelStatus.
class const GetPredictionModelStatusResult({
  /// The model status message.
  final String? message,

  /// Version of the model.
  final String? modelVersion,

  /// The prediction GUID ID.
  final String? predictionGuidId,

  /// The prediction name.
  final String? predictionName,

  /// The signals used.
  final int? signalsUsed,

  /// Prediction model life cycle.  When prediction is in PendingModelConfirmation status, it is allowed to update the status to PendingFeaturing or Active through API.
  final String? status,

  /// The hub name.
  final String? tenantId,

  /// Count of the test set.
  final int? testSetCount,

  /// The training accuracy.
  final int? trainingAccuracy,

  /// Count of the training set.
  final int? trainingSetCount,

  /// Count of the validation set.
  final int? validationSetCount,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'message': ?message,
      'modelVersion': ?modelVersion,
      'predictionGuidId': ?predictionGuidId,
      'predictionName': ?predictionName,
      'signalsUsed': ?signalsUsed,
      'status': ?status,
      'tenantId': ?tenantId,
      'testSetCount': ?testSetCount,
      'trainingAccuracy': ?trainingAccuracy,
      'trainingSetCount': ?trainingSetCount,
      'validationSetCount': ?validationSetCount,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      message: pulumi.decodeOptional(map['message'], pulumi.decodeString),
      modelVersion: pulumi.decodeOptional(
        map['modelVersion'],
        pulumi.decodeString,
      ),
      predictionGuidId: pulumi.decodeOptional(
        map['predictionGuidId'],
        pulumi.decodeString,
      ),
      predictionName: pulumi.decodeOptional(
        map['predictionName'],
        pulumi.decodeString,
      ),
      signalsUsed: pulumi.decodeOptional(map['signalsUsed'], pulumi.decodeInt),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tenantId: pulumi.decodeOptional(map['tenantId'], pulumi.decodeString),
      testSetCount: pulumi.decodeOptional(
        map['testSetCount'],
        pulumi.decodeInt,
      ),
      trainingAccuracy: pulumi.decodeOptional(
        map['trainingAccuracy'],
        pulumi.decodeInt,
      ),
      trainingSetCount: pulumi.decodeOptional(
        map['trainingSetCount'],
        pulumi.decodeInt,
      ),
      validationSetCount: pulumi.decodeOptional(
        map['validationSetCount'],
        pulumi.decodeInt,
      ),
    );
  }
}
