// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_transformer_transformer_config_type_converter_entry.dart';

class const LogTransformerTransformerConfigTypeConverter({
  /// Objects containing the information about the fields to change the type of. You must include at least one entry, and five at most. See `typeConverter` `entry` below for details.
  required final pulumi.Input<
    List<LogTransformerTransformerConfigTypeConverterEntry>
  >
  entries,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entries':
          pulumi.Input.mapInputValue<
            List<LogTransformerTransformerConfigTypeConverterEntry>,
            List<Map<String, dynamic>>
          >(
            entries,
            (value) =>
                pulumi.Input.encodeList<
                  LogTransformerTransformerConfigTypeConverterEntry,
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
          LogTransformerTransformerConfigTypeConverterEntry.fromMap,
        ),
      ),
    );
  }
}
