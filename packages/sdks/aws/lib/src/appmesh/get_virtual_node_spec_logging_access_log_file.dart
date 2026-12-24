// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_logging_access_log_file_format.dart';

class const GetVirtualNodeSpecLoggingAccessLogFile({
  /// Format for the logs. See `spec.logging.access_log.file.format` Block for details.
  required final pulumi.Input<
    List<GetVirtualNodeSpecLoggingAccessLogFileFormat>
  >
  formats,

  /// File path to write access logs to.
  required final pulumi.Input<String> path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'formats':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecLoggingAccessLogFileFormat>,
            List<Map<String, dynamic>>
          >(
            formats,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecLoggingAccessLogFileFormat,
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
          GetVirtualNodeSpecLoggingAccessLogFileFormat.fromMap,
        ),
      ),
      path: pulumi.decodeInput(map['path'], pulumi.decodeString),
    );
  }
}
