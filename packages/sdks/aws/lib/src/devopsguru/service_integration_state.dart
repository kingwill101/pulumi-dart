// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_integration_kms_server_side_encryption.dart';
import 'service_integration_logs_anomaly_detection.dart';
import 'service_integration_ops_center.dart';

/// Input properties used for looking up and filtering ServiceIntegration resources.
class const ServiceIntegrationState({
  /// Information about whether DevOps Guru is configured to encrypt server-side data using KMS. See `kmsServerSideEncryption` below.
  final pulumi.Input<ServiceIntegrationKmsServerSideEncryption?>?
  kmsServerSideEncryption,

  /// Information about whether DevOps Guru is configured to perform log anomaly detection on Amazon CloudWatch log groups. See `logsAnomalyDetection` below.
  final pulumi.Input<ServiceIntegrationLogsAnomalyDetection?>?
  logsAnomalyDetection,

  /// Information about whether DevOps Guru is configured to create an OpsItem in AWS Systems Manager OpsCenter for each created insight. See `opsCenter` below.
  final pulumi.Input<ServiceIntegrationOpsCenter?>? opsCenter,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsServerSideEncryption':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIntegrationKmsServerSideEncryption,
            Map<String, dynamic>
          >(kmsServerSideEncryption, (value) => value.toMap()),
      'logsAnomalyDetection':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIntegrationLogsAnomalyDetection,
            Map<String, dynamic>
          >(logsAnomalyDetection, (value) => value.toMap()),
      'opsCenter':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceIntegrationOpsCenter,
            Map<String, dynamic>
          >(opsCenter, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsServerSideEncryption: pulumi.decodeOptionalObjectInput(
        map['kmsServerSideEncryption'],
        ServiceIntegrationKmsServerSideEncryption.fromMap,
      ),
      logsAnomalyDetection: pulumi.decodeOptionalObjectInput(
        map['logsAnomalyDetection'],
        ServiceIntegrationLogsAnomalyDetection.fromMap,
      ),
      opsCenter: pulumi.decodeOptionalObjectInput(
        map['opsCenter'],
        ServiceIntegrationOpsCenter.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
