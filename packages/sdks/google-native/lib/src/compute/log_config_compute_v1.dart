// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_cloud_audit_options_compute_v1.dart';
import 'log_config_counter_options_compute_v1.dart';
import 'log_config_data_access_options_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigComputeV1({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCloudAuditOptionsComputeV1?>? cloudAudit,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCounterOptionsComputeV1?>? counter,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigDataAccessOptionsComputeV1?>? dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCloudAuditOptionsComputeV1,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCounterOptionsComputeV1,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigDataAccessOptionsComputeV1,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeOptionalObjectInput(
        map['cloudAudit'],
        LogConfigCloudAuditOptionsComputeV1.fromMap,
      ),
      counter: pulumi.decodeOptionalObjectInput(
        map['counter'],
        LogConfigCounterOptionsComputeV1.fromMap,
      ),
      dataAccess: pulumi.decodeOptionalObjectInput(
        map['dataAccess'],
        LogConfigDataAccessOptionsComputeV1.fromMap,
      ),
    );
  }
}
