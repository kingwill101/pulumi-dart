// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_detector_feature.dart';

/// Result data returned by getDetector.
class const GetDetectorResult({
  /// ARN of the detector.
  final String? arn,

  /// Current configuration of the detector features.
  final List<GetDetectorFeature>? features,

  /// Frequency of notifications sent about subsequent finding occurrences.
  final String? findingPublishingFrequency,
  final String? id,
  final String? region,

  /// Service-linked role that grants GuardDuty access to the resources in the AWS account.
  final String? serviceRoleArn,

  /// Current status of the detector.
  final String? status,

  /// Map of tags for the resource.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'features': ?switch (features) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDetectorFeature, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'findingPublishingFrequency': ?findingPublishingFrequency,
      'id': ?id,
      'region': ?region,
      'serviceRoleArn': ?serviceRoleArn,
      'status': ?status,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      features: pulumi.decodeOptional(
        map['features'],
        (value) => pulumi.decodeObjectList(value, GetDetectorFeature.fromMap),
      ),
      findingPublishingFrequency: pulumi.decodeOptional(
        map['findingPublishingFrequency'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceRoleArn: pulumi.decodeOptional(
        map['serviceRoleArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
