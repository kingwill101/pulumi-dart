// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_transformer_transformer_config_move_key_entry.dart';

class const LogTransformerTransformerConfigMoveKey({
  /// Objects containing the information about the keys to move to the log event. You must include at least one entry, and five at most. See `moveKeys` `entry` below for details.
  required final pulumi.Input<List<LogTransformerTransformerConfigMoveKeyEntry>>
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          pulumi.Input.mapInputValue<
            List<LogTransformerTransformerConfigMoveKeyEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  LogTransformerTransformerConfigMoveKeyEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entries: pulumi.decodeInput(
        map['entries'],
        (value) => pulumi.decodeObjectList(
          value,
          LogTransformerTransformerConfigMoveKeyEntry.fromMap,
        ),
      ),
    );
  }
}
