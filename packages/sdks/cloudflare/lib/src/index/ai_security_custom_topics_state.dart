// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ai_security_custom_topics_topic.dart';

/// Input properties used for looking up and filtering AiSecurityCustomTopics resources.
class const AiSecurityCustomTopicsState({
  /// Custom topic categories for AI Security for Apps content detection.
  final pulumi.Input<List<AiSecurityCustomTopicsTopic>?>? topics,

  /// Defines the zone.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'topics':
          ?pulumi.Input.mapOptionalInputValue<
            List<AiSecurityCustomTopicsTopic>,
            List<Map<String, dynamic>>
          >(
            topics,
            (value) =>
                pulumi.Input.encodeList<
                  AiSecurityCustomTopicsTopic,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      topics: pulumi.decodeOptionalInput(
        map['topics'],
        (value) =>
            pulumi.decodeObjectList(value, AiSecurityCustomTopicsTopic.fromMap),
      ),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
