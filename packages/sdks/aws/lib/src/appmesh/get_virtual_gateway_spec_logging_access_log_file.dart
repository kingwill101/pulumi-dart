// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_logging_access_log_file_format.dart';

class const GetVirtualGatewaySpecLoggingAccessLogFile({
  required final pulumi.Input<
    List<GetVirtualGatewaySpecLoggingAccessLogFileFormat>
  >
  formats,
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'formats':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecLoggingAccessLogFileFormat>,
            List<Map<String, dynamic>>
          >(
            formats,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecLoggingAccessLogFileFormat,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      formats: pulumi.decodeInput(
        map['formats'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecLoggingAccessLogFileFormat.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
