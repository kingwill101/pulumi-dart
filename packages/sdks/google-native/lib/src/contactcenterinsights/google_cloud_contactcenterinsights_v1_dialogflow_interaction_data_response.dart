// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dialogflow interaction data.
class const GoogleCloudContactcenterinsightsV1DialogflowInteractionDataResponse({
  /// The confidence of the match ranging from 0.0 (completely uncertain) to 1.0 (completely certain).
  required final pulumi.Input<double> confidence,

  /// The Dialogflow intent resource path. Format: projects/{project}/agent/{agent}/intents/{intent}
  required final pulumi.Input<String> dialogflowIntentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'confidence': confidence,
      'dialogflowIntentId': dialogflowIntentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      confidence: pulumi.decodeInput(map['confidence'], pulumi.decodeNumber),
      dialogflowIntentId: pulumi.decodeInput(
        map['dialogflowIntentId'],
        pulumi.decodeString,
      ),
    );
  }
}
