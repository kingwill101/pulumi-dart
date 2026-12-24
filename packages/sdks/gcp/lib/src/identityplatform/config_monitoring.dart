// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'config_monitoring_request_logging.dart';

class const ConfigMonitoring({
  /// Configuration for logging requests made to this project to Stackdriver Logging
  /// Structure is documented below.
  final pulumi.Input<ConfigMonitoringRequestLogging?>? requestLogging,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requestLogging':
          ?pulumi.Input.mapOptionalInputValue<
            ConfigMonitoringRequestLogging,
            Map<String, dynamic>
          >(requestLogging, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requestLogging: pulumi.decodeOptionalObjectInput(
        map['requestLogging'],
        ConfigMonitoringRequestLogging.fromMap,
      ),
    );
  }
}
