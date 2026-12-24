// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_virtual_node_spec_logging_access_log.dart';

class const GetVirtualNodeSpecLogging({
  /// Access log configuration for a virtual node. See `spec.logging.access_log` Block for details.
  required final pulumi.Input<List<GetVirtualNodeSpecLoggingAccessLog>>
  accessLogs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLogs':
          pulumi.Input.mapInputValue<
            List<GetVirtualNodeSpecLoggingAccessLog>,
            List<Map<String, dynamic>>
          >(
            accessLogs,
            (value) =>
                pulumi.Input.encodeList<
                  GetVirtualNodeSpecLoggingAccessLog,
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
          GetVirtualNodeSpecLoggingAccessLog.fromMap,
        ),
      ),
    );
  }
}
