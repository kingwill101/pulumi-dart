// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_compute_v1.dart';
import 'log_config_cloud_audit_options_log_name_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCloudAuditOptionsComputeV1({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<AuthorizationLoggingOptionsComputeV1?>?
  authorizationLoggingOptions,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCloudAuditOptionsLogNameComputeV1?>? logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsComputeV1,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCloudAuditOptionsLogNameComputeV1,
            String
          >(logName, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsComputeV1.fromMap,
      ),
      logName: pulumi.decodeEnumOptionalInput(
        map['logName'],
        LogConfigCloudAuditOptionsLogNameComputeV1.fromValue,
      ),
    );
  }
}
