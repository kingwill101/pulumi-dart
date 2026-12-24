// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_transformer_transformer_config_rename_key_entry.dart';

class const LogTransformerTransformerConfigRenameKey({
  /// Objects containing the information about the keys to rename. You must include at least one entry, and five at most. See `renameKeys` `entry` below for details.
  required final pulumi.Input<
    List<LogTransformerTransformerConfigRenameKeyEntry>
  >
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          pulumi.Input.mapInputValue<
            List<LogTransformerTransformerConfigRenameKeyEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  LogTransformerTransformerConfigRenameKeyEntry,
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
          LogTransformerTransformerConfigRenameKeyEntry.fromMap,
        ),
      ),
    );
  }
}
