// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_ai_security_custom_topics_topic.dart';

/// Result data returned by getAiSecurityCustomTopics.
class const GetAiSecurityCustomTopicsResult({
  /// Defines the zone.
  final String? id,

  /// Custom topic categories for AI Security for Apps content detection.
  final List<GetAiSecurityCustomTopicsTopic>? topics,

  /// Defines the zone.
  final String? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'topics': ?switch (topics) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAiSecurityCustomTopicsTopic,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      topics: pulumi.decodeOptional(
        map['topics'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAiSecurityCustomTopicsTopic.fromMap,
        ),
      ),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
    );
  }
}
