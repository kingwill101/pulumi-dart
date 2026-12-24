// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'content.dart';
import 'impact_details.dart';

/// Impact category properties.
class const InsightProperties({
  /// additional details of the insight.
  final pulumi.Input<dynamic>? additionalDetails,

  /// category of the insight.
  required final pulumi.Input<String> category,

  /// Contains title & description for the insight
  required final pulumi.Input<Content> content,

  /// Identifier of the event that has been correlated with this insight. This can be used to aggregate insights for the same event.
  final pulumi.Input<String?>? eventId,

  /// Time of the event, which has been correlated the impact.
  final pulumi.Input<String?>? eventTime,

  /// Identifier that can be used to group similar insights.
  final pulumi.Input<String?>? groupId,

  /// details of of the impact for which insight has been generated.
  required final pulumi.Input<ImpactDetails> impact,

  /// unique id of the insight.
  required final pulumi.Input<String> insightUniqueId,

  /// status of the insight. example resolved, repaired, other.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalDetails': ?additionalDetails,
      'category': category,
      'content': pulumi.Input.mapInputValue<Content, Map<String, dynamic>>(
        content,
        (value) => value.toMap(),
      ),
      'eventId': ?eventId,
      'eventTime': ?eventTime,
      'groupId': ?groupId,
      'impact': pulumi.Input.mapInputValue<ImpactDetails, Map<String, dynamic>>(
        impact,
        (value) => value.toMap(),
      ),
      'insightUniqueId': insightUniqueId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalDetails: pulumi.decodeOptionalInput(
        map['additionalDetails'],
        (value) => value,
      ),
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      content: pulumi.decodeObjectInput(map['content'], Content.fromMap),
      eventId: pulumi.decodeOptionalInput(map['eventId'], pulumi.decodeString),
      eventTime: pulumi.decodeOptionalInput(
        map['eventTime'],
        pulumi.decodeString,
      ),
      groupId: pulumi.decodeOptionalInput(map['groupId'], pulumi.decodeString),
      impact: pulumi.decodeObjectInput(map['impact'], ImpactDetails.fromMap),
      insightUniqueId: pulumi.decodeInput(
        map['insightUniqueId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
