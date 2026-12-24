// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_logging_access_log_file_format_json.dart';

class const GetVirtualGatewaySpecLoggingAccessLogFileFormat({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecLoggingAccessLogFileFormatJson>
  >
  jsons,
  required final pulumi.Input<String> text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'jsons':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecLoggingAccessLogFileFormatJson>,
            List<Map<String, dynamic>>
          >(
            jsons,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecLoggingAccessLogFileFormatJson,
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
          GetVirtualGatewaySpecLoggingAccessLogFileFormatJson.fromMap,
        ),
      ),
      text: pulumi.decodeInput(map['text'], pulumi.decodeString),
    );
  }
}
