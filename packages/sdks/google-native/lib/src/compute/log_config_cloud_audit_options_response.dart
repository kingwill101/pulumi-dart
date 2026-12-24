// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'authorization_logging_options_response.dart';

/// This is deprecated and has no effect. Do not use.
class const LogConfigCloudAuditOptionsResponse({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<AuthorizationLoggingOptionsResponse>
  authorizationLoggingOptions,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> logName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationLoggingOptions':
          pulumi.Input.mapInputValue<
            AuthorizationLoggingOptionsResponse,
            Map<String, dynamic>
          >(authorizationLoggingOptions, (value) => value.toMap()),
      'logName': logName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationLoggingOptions: pulumi.decodeObjectInput(
        map['authorizationLoggingOptions'],
        AuthorizationLoggingOptionsResponse.fromMap,
      ),
      logName: pulumi.decodeInput(map['logName'], pulumi.decodeString),
    );
  }
}
