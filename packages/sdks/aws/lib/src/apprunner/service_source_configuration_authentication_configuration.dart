// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceSourceConfigurationAuthenticationConfiguration({
  /// ARN of the IAM role that grants the App Runner service access to a source repository. Required for ECR image repositories (but not for ECR Public)
  final pulumi.Input<String?>? accessRoleArn,

  /// ARN of the App Runner connection that enables the App Runner service to connect to a source repository. Required for GitHub code repositories.
  final pulumi.Input<String?>? connectionArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessRoleArn': ?accessRoleArn,
      'connectionArn': ?connectionArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessRoleArn: pulumi.decodeOptionalInput(
        map['accessRoleArn'],
        pulumi.decodeString,
      ),
      connectionArn: pulumi.decodeOptionalInput(
        map['connectionArn'],
        pulumi.decodeString,
      ),
    );
  }
}
