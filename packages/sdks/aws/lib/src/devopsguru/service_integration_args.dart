// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_integration_kms_server_side_encryption.dart';
import 'service_integration_logs_anomaly_detection.dart';
import 'service_integration_ops_center.dart';

/// {@template pulumi_devopsguru_service_integration_service_integration_args_doc}
/// The set of arguments for ServiceIntegration.
/// {@endtemplate}
/// {@macro pulumi_devopsguru_service_integration_service_integration_args_doc}
class const ServiceIntegrationArgs({
  /// Information about whether DevOps Guru is configured to encrypt server-side data using KMS. See `kmsServerSideEncryption` below.
  required final pulumi.Input<ServiceIntegrationKmsServerSideEncryption>
  kmsServerSideEncryption,

  /// Information about whether DevOps Guru is configured to perform log anomaly detection on Amazon CloudWatch log groups. See `logsAnomalyDetection` below.
  required final pulumi.Input<ServiceIntegrationLogsAnomalyDetection>
  logsAnomalyDetection,

  /// Information about whether DevOps Guru is configured to create an OpsItem in AWS Systems Manager OpsCenter for each created insight. See `opsCenter` below.
  required final pulumi.Input<ServiceIntegrationOpsCenter> opsCenter,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kmsServerSideEncryption':
          pulumi.Input.mapInputValue<
            ServiceIntegrationKmsServerSideEncryption,
            Map<String, dynamic>
          >(kmsServerSideEncryption, (value) => value.toMap()),
      'logsAnomalyDetection':
          pulumi.Input.mapInputValue<
            ServiceIntegrationLogsAnomalyDetection,
            Map<String, dynamic>
          >(logsAnomalyDetection, (value) => value.toMap()),
      'opsCenter':
          pulumi.Input.mapInputValue<
            ServiceIntegrationOpsCenter,
            Map<String, dynamic>
          >(opsCenter, (value) => value.toMap()),
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kmsServerSideEncryption: pulumi.decodeObjectInput(
        map['kmsServerSideEncryption'],
        ServiceIntegrationKmsServerSideEncryption.fromMap,
      ),
      logsAnomalyDetection: pulumi.decodeObjectInput(
        map['logsAnomalyDetection'],
        ServiceIntegrationLogsAnomalyDetection.fromMap,
      ),
      opsCenter: pulumi.decodeObjectInput(
        map['opsCenter'],
        ServiceIntegrationOpsCenter.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
