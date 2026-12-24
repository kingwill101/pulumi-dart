// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_cloud_audit_options_response_compute_beta.dart';
import 'log_config_counter_options_response_compute_beta.dart';
import 'log_config_data_access_options_response_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigResponseComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigCloudAuditOptionsResponseComputeBeta>
  cloudAudit,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigCounterOptionsResponseComputeBeta>
  counter,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigDataAccessOptionsResponseComputeBeta>
  dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          pulumi.Input.mapInputValue<
            LogConfigCloudAuditOptionsResponseComputeBeta,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          pulumi.Input.mapInputValue<
            LogConfigCounterOptionsResponseComputeBeta,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          pulumi.Input.mapInputValue<
            LogConfigDataAccessOptionsResponseComputeBeta,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeObjectInput(
        map['cloudAudit'],
        LogConfigCloudAuditOptionsResponseComputeBeta.fromMap,
      ),
      counter: pulumi.decodeObjectInput(
        map['counter'],
        LogConfigCounterOptionsResponseComputeBeta.fromMap,
      ),
      dataAccess: pulumi.decodeObjectInput(
        map['dataAccess'],
        LogConfigDataAccessOptionsResponseComputeBeta.fromMap,
      ),
    );
  }
}
