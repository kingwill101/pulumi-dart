// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'telemetry_config_log_format_metastore_v1alpha.dart';

/// Telemetry Configuration for the Dataproc Metastore service.
class const TelemetryConfigMetastoreV1alpha({
  /// The output format of the Dataproc Metastore service's logs.
  final pulumi.Input<TelemetryConfigLogFormatMetastoreV1alpha?>? logFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logFormat':
          ?pulumi.Input.mapOptionalInputValue<
            TelemetryConfigLogFormatMetastoreV1alpha,
            String
          >(logFormat, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFormat: pulumi.decodeEnumOptionalInput(
        map['logFormat'],
        TelemetryConfigLogFormatMetastoreV1alpha.fromValue,
      ),
    );
  }
}
