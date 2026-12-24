// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_logging_access_log_file_format.dart';

class const VirtualGatewaySpecLoggingAccessLogFile({
  /// Specified format for the logs. See `format` Block for details.
  final pulumi.Input<VirtualGatewaySpecLoggingAccessLogFileFormat?>? format,
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecLoggingAccessLogFileFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        VirtualGatewaySpecLoggingAccessLogFileFormat.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
