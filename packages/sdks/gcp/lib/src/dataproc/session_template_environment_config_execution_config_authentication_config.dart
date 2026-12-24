// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SessionTemplateEnvironmentConfigExecutionConfigAuthenticationConfig({
  /// Authentication type for the user workload running in containers.
  /// Possible values are: `SERVICE_ACCOUNT`, `END_USER_CREDENTIALS`.
  final pulumi.Input<String?>? userWorkloadAuthenticationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userWorkloadAuthenticationType': ?userWorkloadAuthenticationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      userWorkloadAuthenticationType: pulumi.decodeOptionalInput(
        map['userWorkloadAuthenticationType'],
        pulumi.decodeString,
      ),
    );
  }
}
