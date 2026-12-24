// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_compute_beta.dart';
import 'log_config_cloud_audit_options_log_name_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCloudAuditOptionsComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<AuthorizationLoggingOptionsComputeBeta?>?
  authorizationLoggingOptions,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCloudAuditOptionsLogNameComputeBeta?>? logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsComputeBeta,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCloudAuditOptionsLogNameComputeBeta,
            String
          >(logName, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsComputeBeta.fromMap,
      ),
      logName: pulumi.decodeEnumOptionalInput(
        map['logName'],
        LogConfigCloudAuditOptionsLogNameComputeBeta.fromValue,
      ),
    );
  }
}
