// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering LogAnomalyDetector resources.
class const LogAnomalyDetectorState({
  /// Number of days to have visibility on an anomaly. After this time period has elapsed for an anomaly, it will be automatically baselined and the anomaly detector will treat new occurrences of a similar anomaly as normal. Therefore, if you do not correct the cause of an anomaly during the time period specified in `anomalyVisibilityTime`, it will be considered normal going forward and will not be detected as an anomaly. Valid Range: Minimum value of 7. Maximum value of 90.
  final pulumi.Input<int?>? anomalyVisibilityTime,

  /// ARN of the log anomaly detector that you just created.
  final pulumi.Input<String?>? arn,

  /// Name for this anomaly detector.
  final pulumi.Input<String?>? detectorName,
  final pulumi.Input<bool?>? enabled,

  /// Specifies how often the anomaly detector is to run and look for anomalies. Set this value according to the frequency that the log group receives new logs. For example, if the log group receives new log events every 10 minutes, then 15 minutes might be a good setting for `evaluationFrequency`. Valid Values: `ONE_MIN | FIVE_MIN | TEN_MIN | FIFTEEN_MIN | THIRTY_MIN | ONE_HOUR`.
  final pulumi.Input<String?>? evaluationFrequency,

  /// You can use this parameter to limit the anomaly detection model to examine only log events that match the pattern you specify here. For more information, see [Filter and Pattern Syntax](https://docs.aws.amazon.com/AmazonCloudWatch/latest/logs/FilterAndPatternSyntax.html).
  final pulumi.Input<String?>? filterPattern,

  /// Optionally assigns a AWS KMS key to secure this anomaly detector and its findings. If a key is assigned, the anomalies found and the model used by this detector are encrypted at rest with the key. If a key is assigned to an anomaly detector, a user must have permissions for both this key and for the anomaly detector to retrieve information about the anomalies that it finds.
  final pulumi.Input<String?>? kmsKeyId,

  /// Array containing the ARN of the log group that this anomaly detector will watch. You can specify only one log group ARN.
  ///
  /// The following arguments are optional:
  final pulumi.Input<List<String>?>? logGroupArnLists,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'anomalyVisibilityTime': ?anomalyVisibilityTime,
      'arn': ?arn,
      'detectorName': ?detectorName,
      'enabled': ?enabled,
      'evaluationFrequency': ?evaluationFrequency,
      'filterPattern': ?filterPattern,
      'kmsKeyId': ?kmsKeyId,
      'logGroupArnLists': ?logGroupArnLists,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      anomalyVisibilityTime: pulumi.decodeOptionalInput(
        map['anomalyVisibilityTime'],
        pulumi.decodeInt,
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      detectorName: pulumi.decodeOptionalInput(
        map['detectorName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      evaluationFrequency: pulumi.decodeOptionalInput(
        map['evaluationFrequency'],
        pulumi.decodeString,
      ),
      filterPattern: pulumi.decodeOptionalInput(
        map['filterPattern'],
        pulumi.decodeString,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      logGroupArnLists: pulumi.decodeOptionalInput(
        map['logGroupArnLists'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
