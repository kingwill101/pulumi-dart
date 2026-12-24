// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'virtual_gateway_spec_logging_access_log.dart';

class const VirtualGatewaySpecLogging({
  /// Access log configuration for a virtual gateway. See `accessLog` Block for details.
  final pulumi.Input<VirtualGatewaySpecLoggingAccessLog?>? accessLog,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessLog':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualGatewaySpecLoggingAccessLog,
            Map<String, dynamic>
          >(accessLog, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessLog: pulumi.decodeOptionalObjectInput(
        map['accessLog'],
        VirtualGatewaySpecLoggingAccessLog.fromMap,
      ),
    );
  }
}
