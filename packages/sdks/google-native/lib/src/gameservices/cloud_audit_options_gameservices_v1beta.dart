// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_gameservices_v1beta.dart';
import 'cloud_audit_options_log_name_gameservices_v1beta.dart';

/// Write a Cloud Audit log
class const CloudAuditOptionsGameservicesV1beta({
  /// Information used by the Cloud Audit Logging pipeline.
  final pulumi.Input<AuthorizationLoggingOptionsGameservicesV1beta?>?
  authorizationLoggingOptions,

  /// The log_name to populate in the Cloud Audit Record.
  final pulumi.Input<CloudAuditOptionsLogNameGameservicesV1beta?>? logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          ?pulumi.Input.mapOptionalInputValue<
            AuthorizationLoggingOptionsGameservicesV1beta,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName':
          ?pulumi.Input.mapOptionalInputValue<
            CloudAuditOptionsLogNameGameservicesV1beta,
            String
          >(logName, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeOptionalObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsGameservicesV1beta.fromMap,
      ),
      logName: pulumi.decodeEnumOptionalInput(
        map['logName'],
        CloudAuditOptionsLogNameGameservicesV1beta.fromValue,
      ),
    );
  }
}
