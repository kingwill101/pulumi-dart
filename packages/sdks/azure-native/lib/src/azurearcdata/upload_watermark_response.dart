// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Properties on upload watermark.  Mostly timestamp for each upload data type
class const UploadWatermarkResponse({
  /// Last uploaded date for logs from kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? logs,

  /// Last uploaded date for metrics from kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? metrics,

  /// Last uploaded date for usages from kubernetes cluster. Defaults to current date time
  final pulumi.Input<String?>? usages,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'logs': ?logs,
      'metrics': ?metrics,
      'usages': ?usages,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      logs: pulumi.decodeOptionalInput(map['logs'], pulumi.decodeString),
      metrics: pulumi.decodeOptionalInput(map['metrics'], pulumi.decodeString),
      usages: pulumi.decodeOptionalInput(map['usages'], pulumi.decodeString),
    );
  }
}
