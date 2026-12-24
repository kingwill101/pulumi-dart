// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_logging_access_log_file_format_json.dart';

class const VirtualNodeSpecLoggingAccessLogFileFormat({
  /// Logging format for JSON. See `spec.logging.access_log.file.format.json` Block for details.
  final pulumi.Input<List<VirtualNodeSpecLoggingAccessLogFileFormatJson>?>?
  jsons,

  /// Logging format for text. Must be between 1 and 1000 characters in length.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsons':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualNodeSpecLoggingAccessLogFileFormatJson>,
            List<Map<String, dynamic>>
          >(
            jsons,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualNodeSpecLoggingAccessLogFileFormatJson,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': ?text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsons: pulumi.decodeOptionalInput(
        map['jsons'],
        (value) => pulumi.decodeObjectList(
          value,
          VirtualNodeSpecLoggingAccessLogFileFormatJson.fromMap,
        ),
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
