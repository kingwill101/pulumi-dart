// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_sentiment_data_response.dart';

/// One channel of conversation-level sentiment data.
class const GoogleCloudContactcenterinsightsV1ConversationLevelSentimentResponse({
  /// The channel of the audio that the data applies to.
  required final pulumi.Input<int> channelTag,

  /// Data specifying sentiment.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1SentimentDataResponse
  >
  sentimentData,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'channelTag': channelTag,
      'sentimentData':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1SentimentDataResponse,
            Map<String, dynamic>
          >(sentimentData, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      channelTag: pulumi.decodeInput(map['channelTag'], pulumi.decodeInt),
      sentimentData: pulumi.decodeObjectInput(
        map['sentimentData'],
        GoogleCloudContactcenterinsightsV1SentimentDataResponse.fromMap,
      ),
    );
  }
}
