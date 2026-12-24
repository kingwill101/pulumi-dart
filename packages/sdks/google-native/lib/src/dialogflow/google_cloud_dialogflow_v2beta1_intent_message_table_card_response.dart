// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_basic_card_button_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_column_properties_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_image_response.dart';
import 'google_cloud_dialogflow_v2beta1_intent_message_table_card_row_response.dart';

/// Table card for Actions on Google.
class const GoogleCloudDialogflowV2beta1IntentMessageTableCardResponse({
  /// Optional. List of buttons for the card.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse>
  >
  buttons,

  /// Optional. Display properties for the columns in this table.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesResponse>
  >
  columnProperties,

  /// Optional. Image which should be displayed on the card.
  required final pulumi.Input<
    GoogleCloudDialogflowV2beta1IntentMessageImageResponse
  >
  image,

  /// Optional. Rows in this table of data.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageTableCardRowResponse>
  >
  rows,

  /// Optional. Subtitle to the title.
  required final pulumi.Input<String> subtitle,

  /// Title of the card.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttons':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse
            >,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columnProperties':
          pulumi.Input.mapInputValue<
            List<
              GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesResponse
            >,
            List<Map<String, dynamic>>
          >(
            columnProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDialogflowV2beta1IntentMessageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'rows':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2beta1IntentMessageTableCardRowResponse>,
            List<Map<String, dynamic>>
          >(
            rows,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageTableCardRowResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subtitle': subtitle,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttons: pulumi.decodeInput(
        map['buttons'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageBasicCardButtonResponse
              .fromMap,
        ),
      ),
      columnProperties: pulumi.decodeInput(
        map['columnProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageColumnPropertiesResponse
              .fromMap,
        ),
      ),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDialogflowV2beta1IntentMessageImageResponse.fromMap,
      ),
      rows: pulumi.decodeInput(
        map['rows'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageTableCardRowResponse.fromMap,
        ),
      ),
      subtitle: pulumi.decodeInput(map['subtitle'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
