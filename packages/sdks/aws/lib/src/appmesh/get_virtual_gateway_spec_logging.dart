// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_gateway_spec_logging_access_log.dart';

class const GetVirtualGatewaySpecLogging({
  required final pulumi.Input<List<GetVirtualGatewaySpecLoggingAccessLog>>
  accessLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogs':
          pulumi.Input.mapInputValue<
            List<GetVirtualGatewaySpecLoggingAccessLog>,
            List<Map<String, dynamic>>
          >(
            accessLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualGatewaySpecLoggingAccessLog,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLogs: pulumi.decodeInput(
        map['accessLogs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetVirtualGatewaySpecLoggingAccessLog.fromMap,
        ),
      ),
    );
  }
}
