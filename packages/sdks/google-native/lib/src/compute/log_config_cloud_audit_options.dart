// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options.dart';
import 'log_config_cloud_audit_options_log_name.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCloudAuditOptions({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<AuthorizationLoggingOptions?>? authorizationLoggingOptions,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<LogConfigCloudAuditOptionsLogName?>? logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptions,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName':
          ?pulumi.Input.mapOptionalInputValue<
            LogConfigCloudAuditOptionsLogName,
            String
          >(logName, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptions.fromMap,
      ),
      logName: pulumi.decodeEnumOptionalInput(
        map['logName'],
        LogConfigCloudAuditOptionsLogName.fromValue,
      ),
    );
  }
}
