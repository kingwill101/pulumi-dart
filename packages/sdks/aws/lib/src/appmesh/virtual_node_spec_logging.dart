// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_node_spec_logging_access_log.dart';

class const VirtualNodeSpecLogging({
  /// Access log configuration for a virtual node. See `spec.logging.access_log` Block for details.
  final pulumi.Input<VirtualNodeSpecLoggingAccessLog?>? accessLog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLog':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualNodeSpecLoggingAccessLog,
            Map<String, dynamic>
          >(accessLog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLog: pulumi.decodeOptionalObjectInput(
        map['accessLog'],
        VirtualNodeSpecLoggingAccessLog.fromMap,
      ),
    );
  }
}
