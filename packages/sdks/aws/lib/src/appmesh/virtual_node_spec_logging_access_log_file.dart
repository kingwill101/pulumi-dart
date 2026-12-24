// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_logging_access_log_file_format.dart';

class const VirtualNodeSpecLoggingAccessLogFile({
  /// Format for the logs. See `spec.logging.access_log.file.format` Block for details.
  final pulumi.Input<VirtualNodeSpecLoggingAccessLogFileFormat?>? format,

  /// File path to write access logs to. You can use `/dev/stdout` to send access logs to standard out. Must be between 1 and 255 characters in length.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'format':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecLoggingAccessLogFileFormat,
            Map<String, dynamic>
          >(format, (value) => value.toMap()),
      'path': path,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      format: pulumi.decodeOptionalObjectInput(
        map['format'],
        VirtualNodeSpecLoggingAccessLogFileFormat.fromMap,
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
