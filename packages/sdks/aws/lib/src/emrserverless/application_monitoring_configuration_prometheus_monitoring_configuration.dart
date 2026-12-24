// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationMonitoringConfigurationPrometheusMonitoringConfiguration({
  /// The Prometheus remote write URL for sending metrics. Only supported in EMR 7.1.0 and later versions.
  final pulumi.Input<String?>? remoteWriteUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'remoteWriteUrl': ?remoteWriteUrl};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      remoteWriteUrl: pulumi.decodeOptionalInput(
        map['remoteWriteUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
