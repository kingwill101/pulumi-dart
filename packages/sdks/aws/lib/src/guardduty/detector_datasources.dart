// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'detector_datasources_kubernetes.dart';
import 'detector_datasources_malware_protection.dart';
import 'detector_datasources_s3_logs.dart';

class const DetectorDatasources({
  /// Configures [Kubernetes protection](https://docs.aws.amazon.com/guardduty/latest/ug/kubernetes-protection.html). See `kubernetes` below for more details.
  final pulumi.Input<DetectorDatasourcesKubernetes?>? kubernetes,

  /// Configures [Malware Protection](https://docs.aws.amazon.com/guardduty/latest/ug/malware-protection.html). See `malwareProtection` below for more details.
  final pulumi.Input<DetectorDatasourcesMalwareProtection?>? malwareProtection,

  /// Configures [S3 protection](https://docs.aws.amazon.com/guardduty/latest/ug/s3-protection.html). See `s3Logs` below for more details.
  final pulumi.Input<DetectorDatasourcesS3Logs?>? s3Logs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetes':
          ?pulumi.Input.mapOptionalInputValue<
            DetectorDatasourcesKubernetes,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
      'malwareProtection':
          ?pulumi.Input.mapOptionalInputValue<
            DetectorDatasourcesMalwareProtection,
            Map<String, dynamic>
          >(malwareProtection, (value) => value.toMap()),
      's3Logs':
          ?pulumi.Input.mapOptionalInputValue<
            DetectorDatasourcesS3Logs,
            Map<String, dynamic>
          >(s3Logs, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetes: pulumi.decodeOptionalObjectInput(
        map['kubernetes'],
        DetectorDatasourcesKubernetes.fromMap,
      ),
      malwareProtection: pulumi.decodeOptionalObjectInput(
        map['malwareProtection'],
        DetectorDatasourcesMalwareProtection.fromMap,
      ),
      s3Logs: pulumi.decodeOptionalObjectInput(
        map['s3Logs'],
        DetectorDatasourcesS3Logs.fromMap,
      ),
    );
  }
}
