// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_sentiment_data_response.dart';

/// The data for an entity mention annotation. This represents a mention of an `Entity` in the conversation.
class const GoogleCloudContactcenterinsightsV1EntityMentionDataResponse({
  /// The key of this entity in conversation entities. Can be used to retrieve the exact `Entity` this mention is attached to.
  required final pulumi.Input<String> entityUniqueId,

  /// Sentiment expressed for this mention of the entity.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1SentimentDataResponse
  >
  sentiment,

  /// The type of the entity mention.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entityUniqueId': entityUniqueId,
      'sentiment':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1SentimentDataResponse,
            Map<String, dynamic>
          >(sentiment, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entityUniqueId: pulumi.decodeInput(
        map['entityUniqueId'],
        pulumi.decodeString,
      ),
      sentiment: pulumi.decodeObjectInput(
        map['sentiment'],
        GoogleCloudContactcenterinsightsV1SentimentDataResponse.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
