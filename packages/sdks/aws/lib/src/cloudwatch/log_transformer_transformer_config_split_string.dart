// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_transformer_transformer_config_split_string_entry.dart';

class const LogTransformerTransformerConfigSplitString({
  /// Objects containing the information about the fields to split. You must include at least one entry, and ten at most. See `splitString` `entry` below for details.
  required final pulumi.Input<
    List<LogTransformerTransformerConfigSplitStringEntry>
  >
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          pulumi.Input.mapInputValue<
            List<LogTransformerTransformerConfigSplitStringEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  LogTransformerTransformerConfigSplitStringEntry,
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
          LogTransformerTransformerConfigSplitStringEntry.fromMap,
        ),
      ),
    );
  }
}
