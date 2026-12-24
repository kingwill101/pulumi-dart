// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options.dart';
import 'cloud_audit_options_log_name.dart';

/// Write a Cloud Audit log
class const CloudAuditOptions({
  /// Information used by the Cloud Audit Logging pipeline.
  final pulumi.Input<AuthorizationLoggingOptions?>? authorizationLoggingOptions,

  /// The log_name to populate in the Cloud Audit Record.
  final pulumi.Input<CloudAuditOptionsLogName?>? logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptions,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName':
          ?pulumi.Input.mapOptionalInputValue<CloudAuditOptionsLogName, String>(
            logName,
            (value) => value.wireValue,
          ),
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
        CloudAuditOptionsLogName.fromValue,
      ),
    );
  }
}
