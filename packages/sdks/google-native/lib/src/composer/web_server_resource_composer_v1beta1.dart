// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for resources used by Airflow web server.
class const WebServerResourceComposerV1beta1({
  /// Optional. CPU request and limit for Airflow web server.
  final pulumi.Input<double?>? cpu,

  /// Optional. Memory (GB) request and limit for Airflow web server.
  final pulumi.Input<double?>? memoryGb,

  /// Optional. Storage (GB) request and limit for Airflow web server.
  final pulumi.Input<double?>? storageGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': ?cpu,
      'memoryGb': ?memoryGb,
      'storageGb': ?storageGb,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeOptionalInput(map['cpu'], pulumi.decodeNumber),
      memoryGb: pulumi.decodeOptionalInput(
        map['memoryGb'],
        pulumi.decodeNumber,
      ),
      storageGb: pulumi.decodeOptionalInput(
        map['storageGb'],
        pulumi.decodeNumber,
      ),
    );
  }
}
