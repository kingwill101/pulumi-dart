// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Telemetry Configuration for the Dataproc Metastore service.
class const TelemetryConfigResponseMetastoreV1alpha({
  /// The output format of the Dataproc Metastore service's logs.
  required final pulumi.Input<String> logFormat,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'logFormat': logFormat};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logFormat: pulumi.decodeInput(map['logFormat'], pulumi.decodeString),
    );
  }
}
