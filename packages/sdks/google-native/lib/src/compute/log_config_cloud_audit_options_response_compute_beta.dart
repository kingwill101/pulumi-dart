// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_response_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCloudAuditOptionsResponseComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<AuthorizationLoggingOptionsResponseComputeBeta>
  authorizationLoggingOptions,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          pulumi.Input.mapInputValue<
            AuthorizationLoggingOptionsResponseComputeBeta,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName': logName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsResponseComputeBeta.fromMap,
      ),
      logName: pulumi.decodeInput(map['logName'], pulumi.decodeString),
    );
  }
}
