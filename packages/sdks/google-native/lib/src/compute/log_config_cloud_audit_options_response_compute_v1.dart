// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_response_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCloudAuditOptionsResponseComputeV1({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<AuthorizationLoggingOptionsResponseComputeV1>
  authorizationLoggingOptions,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          pulumi.Input.mapInputValue<
            AuthorizationLoggingOptionsResponseComputeV1,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName': logName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsResponseComputeV1.fromMap,
      ),
      logName: pulumi.decodeInput(map['logName'], pulumi.decodeString),
    );
  }
}
