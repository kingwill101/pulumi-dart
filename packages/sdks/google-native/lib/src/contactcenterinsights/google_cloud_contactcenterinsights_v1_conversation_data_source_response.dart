// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_contactcenterinsights_v1_dialogflow_source_response.dart';
import 'google_cloud_contactcenterinsights_v1_gcs_source_response.dart';

/// The conversation source, which is a combination of transcript, audio, and metadata.
class const GoogleCloudContactcenterinsightsV1ConversationDataSourceResponse({
  /// The source when the conversation comes from Dialogflow.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1DialogflowSourceResponse
  >
  dialogflowSource,

  /// A Cloud Storage location specification for the audio and transcript.
  required final pulumi.Input<
    GoogleCloudContactcenterinsightsV1GcsSourceResponse
  >
  gcsSource,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dialogflowSource':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1DialogflowSourceResponse,
            Map<String, dynamic>
          >(dialogflowSource, (value) => value.toMap()),
      'gcsSource':
          pulumi.Input.mapInputValue<
            GoogleCloudContactcenterinsightsV1GcsSourceResponse,
            Map<String, dynamic>
          >(gcsSource, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dialogflowSource: pulumi.decodeObjectInput(
        map['dialogflowSource'],
        GoogleCloudContactcenterinsightsV1DialogflowSourceResponse.fromMap,
      ),
      gcsSource: pulumi.decodeObjectInput(
        map['gcsSource'],
        GoogleCloudContactcenterinsightsV1GcsSourceResponse.fromMap,
      ),
    );
  }
}
