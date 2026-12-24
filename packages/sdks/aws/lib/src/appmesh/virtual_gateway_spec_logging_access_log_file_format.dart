// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_logging_access_log_file_format_json.dart';

class const VirtualGatewaySpecLoggingAccessLogFileFormat({
  /// Logging format for JSON. See `json` Block for details.
  final pulumi.Input<List<VirtualGatewaySpecLoggingAccessLogFileFormatJson>?>?
  jsons,

  /// Logging format for text. Must be between 1 and 1000 characters in length.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsons':
          ?pulumi.Input.mapOptionalInputValue<
            List<VirtualGatewaySpecLoggingAccessLogFileFormatJson>,
            List<Map<String, dynamic>>
          >(
            jsons,
            (value) =>
                pulumi.Input.encodeList<
                  VirtualGatewaySpecLoggingAccessLogFileFormatJson,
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
          VirtualGatewaySpecLoggingAccessLogFileFormatJson.fromMap,
        ),
      ),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
