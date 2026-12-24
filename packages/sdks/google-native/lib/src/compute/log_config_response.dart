// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'log_config_cloud_audit_options_response.dart';
import 'log_config_counter_options_response.dart';
import 'log_config_data_access_options_response.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigResponse({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigCloudAuditOptionsResponse> cloudAudit,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigCounterOptionsResponse> counter,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<LogConfigDataAccessOptionsResponse> dataAccess,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cloudAudit':
          pulumi.Input.mapInputValue<
            LogConfigCloudAuditOptionsResponse,
            Map<String, dynamic>
          >(cloudAudit, (value) => value.toMap()),
      'counter':
          pulumi.Input.mapInputValue<
            LogConfigCounterOptionsResponse,
            Map<String, dynamic>
          >(counter, (value) => value.toMap()),
      'dataAccess':
          pulumi.Input.mapInputValue<
            LogConfigDataAccessOptionsResponse,
            Map<String, dynamic>
          >(dataAccess, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cloudAudit: pulumi.decodeObjectInput(
        map['cloudAudit'],
        LogConfigCloudAuditOptionsResponse.fromMap,
      ),
      counter: pulumi.decodeObjectInput(
        map['counter'],
        LogConfigCounterOptionsResponse.fromMap,
      ),
      dataAccess: pulumi.decodeObjectInput(
        map['dataAccess'],
        LogConfigDataAccessOptionsResponse.fromMap,
      ),
    );
  }
}
