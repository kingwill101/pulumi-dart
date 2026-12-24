// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_logging_access_log_file.dart';

class const VirtualNodeSpecLoggingAccessLog({
  /// File object to send virtual node access logs to. See `spec.logging.access_log.file` Block for details.
  final pulumi.Input<VirtualNodeSpecLoggingAccessLogFile?>? file,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecLoggingAccessLogFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        VirtualNodeSpecLoggingAccessLogFile.fromMap,
      ),
    );
  }
}
