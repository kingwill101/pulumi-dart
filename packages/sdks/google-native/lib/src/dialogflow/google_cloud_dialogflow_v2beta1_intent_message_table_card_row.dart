// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dialogflow_v2beta1_intent_message_table_card_cell.dart';

/// Row of TableCard.
class const GoogleCloudDialogflowV2beta1IntentMessageTableCardRow({
  /// Optional. List of cells that make up this row.
  final pulumi.Input<
    List<GoogleCloudDialogflowV2beta1IntentMessageTableCardCell>?
  >?
  cells,

  /// Optional. Whether to add a visual divider after this row.
  final pulumi.Input<bool?>? dividerAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cells':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDialogflowV2beta1IntentMessageTableCardCell>,
            List<Map<String, dynamic>>
          >(
            cells,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDialogflowV2beta1IntentMessageTableCardCell,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'dividerAfter': ?dividerAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDialogflowV2beta1IntentMessageTableCardCell.fromMap,
        ),
      ),
      dividerAfter: pulumi.decodeOptionalInput(
        map['dividerAfter'],
        pulumi.decodeBool,
      ),
    );
  }
}
