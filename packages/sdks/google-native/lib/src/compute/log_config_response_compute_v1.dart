// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_cloud_audit_options_response_compute_v1.dart';
import 'log_config_counter_options_response_compute_v1.dart';
import 'log_config_data_access_options_response_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigResponseComputeV1({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigCloudAuditOptionsResponseComputeV1>
  cloudAudit,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigCounterOptionsResponseComputeV1> counter,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigDataAccessOptionsResponseComputeV1>
  dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          pulumi.Input.mapInputValue<
            LogConfigCloudAuditOptionsResponseComputeV1,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          pulumi.Input.mapInputValue<
            LogConfigCounterOptionsResponseComputeV1,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          pulumi.Input.mapInputValue<
            LogConfigDataAccessOptionsResponseComputeV1,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeObjectInput(
        map['cloudAudit'],
        LogConfigCloudAuditOptionsResponseComputeV1.fromMap,
      ),
      counter: pulumi.decodeObjectInput(
        map['counter'],
        LogConfigCounterOptionsResponseComputeV1.fromMap,
      ),
      dataAccess: pulumi.decodeObjectInput(
        map['dataAccess'],
        LogConfigDataAccessOptionsResponseComputeV1.fromMap,
      ),
    );
  }
}
