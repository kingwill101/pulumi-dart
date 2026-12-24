// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// RAI Custom Topic properties.
class const RaiTopicPropertiesResponse({
  /// Creation time of the custom topic.
  final pulumi.Input<String?>? createdAt,

  /// Description of the custom topic.
  final pulumi.Input<String?>? description,

  /// Failed reason if the status is Failed.
  final pulumi.Input<String?>? failedReason,

  /// Last modified time of the custom topic.
  final pulumi.Input<String?>? lastModifiedAt,

  /// Sample blob url for the custom topic.
  final pulumi.Input<String?>? sampleBlobUrl,

  /// Status of the custom topic.
  final pulumi.Input<String?>? status,

  /// The unique identifier of the custom topic.
  final pulumi.Input<String?>? topicId,

  /// The name of the custom topic.
  final pulumi.Input<String?>? topicName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'description': ?description,
      'failedReason': ?failedReason,
      'lastModifiedAt': ?lastModifiedAt,
      'sampleBlobUrl': ?sampleBlobUrl,
      'status': ?status,
      'topicId': ?topicId,
      'topicName': ?topicName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      failedReason: pulumi.decodeOptionalInput(
        map['failedReason'],
        pulumi.decodeString,
      ),
      lastModifiedAt: pulumi.decodeOptionalInput(
        map['lastModifiedAt'],
        pulumi.decodeString,
      ),
      sampleBlobUrl: pulumi.decodeOptionalInput(
        map['sampleBlobUrl'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      topicId: pulumi.decodeOptionalInput(map['topicId'], pulumi.decodeString),
      topicName: pulumi.decodeOptionalInput(
        map['topicName'],
        pulumi.decodeString,
      ),
    );
  }
}
