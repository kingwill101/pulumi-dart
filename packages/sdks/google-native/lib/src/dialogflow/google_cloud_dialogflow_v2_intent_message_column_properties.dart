// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_column_properties_horizontal_alignment.dart';

/// Column properties for TableCard.
class const GoogleCloudDialogflowV2IntentMessageColumnProperties({
  /// Column heading.
  required final pulumi.Input<String> header,

  /// Optional. Defines text alignment for all cells in this column.
  final pulumi.Input<
    GoogleCloudDialogflowV2IntentMessageColumnPropertiesHorizontalAlignment?
  >?
  horizontalAlignment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header': header,
      'horizontalAlignment':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDialogflowV2IntentMessageColumnPropertiesHorizontalAlignment,
            String
          >(horizontalAlignment, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      header: pulumi.decodeInput(map['header'], pulumi.decodeString),
      horizontalAlignment: pulumi.decodeEnumOptionalInput(
        map['horizontalAlignment'],
        GoogleCloudDialogflowV2IntentMessageColumnPropertiesHorizontalAlignment
            .fromValue,
      ),
    );
  }
}
