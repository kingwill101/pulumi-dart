// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_config_log_format.dart';

/// Telemetry Configuration for the Dataproc Metastore service.
class const TelemetryConfig({
  /// The output format of the Dataproc Metastore service's logs.
  final pulumi.Input<TelemetryConfigLogFormat?>? logFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logFormat':
          ?pulumi.Input.mapOptionalInputValue<TelemetryConfigLogFormat, String>(
            logFormat,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFormat: pulumi.decodeEnumOptionalInput(
        map['logFormat'],
        TelemetryConfigLogFormat.fromValue,
      ),
    );
  }
}
