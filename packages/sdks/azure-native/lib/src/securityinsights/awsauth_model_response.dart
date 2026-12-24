// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Model for API authentication with AWS.
class const AWSAuthModelResponse({
  /// AWS STS assume role external ID. This is used to prevent the confused deputy problem: 'https://docs.aws.amazon.com/IAM/latest/UserGuide/confused-deputy.html'
  final pulumi.Input<String?>? externalId,

  /// AWS STS assume role ARN
  required final pulumi.Input<String> roleArn,

  /// Type of paging
  /// Expected value is 'AWS'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalId': ?externalId,
      'roleArn': roleArn,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
