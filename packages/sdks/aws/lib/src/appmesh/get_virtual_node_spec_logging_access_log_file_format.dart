// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_logging_access_log_file_format_json.dart';

class const GetVirtualNodeSpecLoggingAccessLogFileFormat({
  /// Logging format for JSON. See `spec.logging.access_log.file.format.json` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecLoggingAccessLogFileFormatJson>
  >
  jsons,

  /// Logging format for text.
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsons':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecLoggingAccessLogFileFormatJson>,
            List<Map<String, dynamic>>
          >(
            jsons,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecLoggingAccessLogFileFormatJson,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'text': text,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      jsons: pulumi.decodeInput(
        map['jsons'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualNodeSpecLoggingAccessLogFileFormatJson.fromMap,
        ),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
