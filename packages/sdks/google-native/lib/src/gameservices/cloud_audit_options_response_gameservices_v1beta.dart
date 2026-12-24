// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_response_gameservices_v1beta.dart';

/// Write a Cloud Audit log
class const CloudAuditOptionsResponseGameservicesV1beta({
  /// Information used by the Cloud Audit Logging pipeline.
  required final pulumi.Input<
    AuthorizationLoggingOptionsResponseGameservicesV1beta
  >
  authorizationLoggingOptions,

  /// The log_name to populate in the Cloud Audit Record.
  required final pulumi.Input<String> logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          pulumi.Input.mapInputValue<
            AuthorizationLoggingOptionsResponseGameservicesV1beta,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName': logName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsResponseGameservicesV1beta.fromMap,
      ),
      logName: pulumi.decodeInput(map['logName'], pulumi.decodeString),
    );
  }
}
