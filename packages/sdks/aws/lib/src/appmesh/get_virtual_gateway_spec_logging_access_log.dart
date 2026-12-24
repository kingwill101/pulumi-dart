// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_logging_access_log_file.dart';

class const GetVirtualGatewaySpecLoggingAccessLog({
  required final pulumi.Input<List<GetVirtualGatewaySpecLoggingAccessLogFile>>
  files,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'files':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecLoggingAccessLogFile>,
            List<Map<String, dynamic>>
          >(
            files,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecLoggingAccessLogFile,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      files: pulumi.decodeInput(
        map['files'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecLoggingAccessLogFile.fromMap,
        ),
      ),
    );
  }
}
