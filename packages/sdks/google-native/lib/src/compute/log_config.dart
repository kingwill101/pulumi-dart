// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_cloud_audit_options.dart';
import 'log_config_counter_options.dart';
import 'log_config_data_access_options.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfig({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCloudAuditOptions?>? cloudAudit,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCounterOptions?>? counter,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigDataAccessOptions?>? dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCloudAuditOptions,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCounterOptions,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigDataAccessOptions,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeOptionalObjectInput(
        map['cloudAudit'],
        LogConfigCloudAuditOptions.fromMap,
      ),
      counter: pulumi.decodeOptionalObjectInput(
        map['counter'],
        LogConfigCounterOptions.fromMap,
      ),
      dataAccess: pulumi.decodeOptionalObjectInput(
        map['dataAccess'],
        LogConfigDataAccessOptions.fromMap,
      ),
    );
  }
}
