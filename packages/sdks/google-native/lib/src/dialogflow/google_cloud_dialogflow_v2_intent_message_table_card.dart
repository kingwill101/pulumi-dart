// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_basic_card_button.dart';
import 'google_cloud_dialogflow_v2_intent_message_column_properties.dart';
import 'google_cloud_dialogflow_v2_intent_message_image.dart';
import 'google_cloud_dialogflow_v2_intent_message_table_card_row.dart';

/// Table card for Actions on Google.
class const GoogleCloudDialogflowV2IntentMessageTableCard({
  /// Optional. List of buttons for the card.
  final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageBasicCardButton>?
  >?
  buttons,

  /// Optional. Display properties for the columns in this table.
  final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageColumnProperties>?
  >?
  columnProperties,

  /// Optional. Image which should be displayed on the card.
  final pulumi.Input<GoogleCloudDialogflowV2IntentMessageImage?>? image,

  /// Optional. Rows in this table of data.
  final pulumi.Input<List<GoogleCloudDialogflowV2IntentMessageTableCardRow>?>?
  rows,

  /// Optional. Subtitle to the title.
  final pulumi.Input<String?>? subtitle,

  /// Title of the card.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'buttons':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowV2IntentMessageBasicCardButton>,
            List<Map<String, dynamic>>
          >(
            buttons,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageBasicCardButton,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'columnProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowV2IntentMessageColumnProperties>,
            List<Map<String, dynamic>>
          >(
            columnProperties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageColumnProperties,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'rows':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowV2IntentMessageTableCardRow>,
            List<Map<String, dynamic>>
          >(
            rows,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageTableCardRow,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subtitle': ?subtitle,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      buttons: pulumi.decodeOptionalInput(
        map['buttons'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageBasicCardButton.fromMap,
        ),
      ),
      columnProperties: pulumi.decodeOptionalInput(
        map['columnProperties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageColumnProperties.fromMap,
        ),
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDialogflowV2IntentMessageImage.fromMap,
      ),
      rows: pulumi.decodeOptionalInput(
        map['rows'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageTableCardRow.fromMap,
        ),
      ),
      subtitle: pulumi.decodeOptionalInput(
        map['subtitle'],
        pulumi.decodeString,
      ),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
