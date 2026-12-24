// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2_intent_message_table_card_cell_response.dart';

/// Row of TableCard.
class const GoogleCloudDialogflowV2IntentMessageTableCardRowResponse({
  /// Optional. List of cells that make up this row.
  required final pulumi.Input<
    List<GoogleCloudDialogflowV2IntentMessageTableCardCellResponse>
  >
  cells,

  /// Optional. Whether to add a visual divider after this row.
  required final pulumi.Input<bool> dividerAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cells':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDialogflowV2IntentMessageTableCardCellResponse>,
            List<Map<String, dynamic>>
          >(
            cells,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2IntentMessageTableCardCellResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dividerAfter': dividerAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cells: pulumi.decodeInput(
        map['cells'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2IntentMessageTableCardCellResponse.fromMap,
        ),
      ),
      dividerAfter: pulumi.decodeInput(map['dividerAfter'], pulumi.decodeBool),
    );
  }
}
