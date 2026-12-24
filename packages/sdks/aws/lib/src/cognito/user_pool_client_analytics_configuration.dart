// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolClientAnalyticsConfiguration({
  /// Application ARN for an AWS End User Messaging application. Conflicts with `externalId` and `roleArn`.
  final pulumi.Input<String?>? applicationArn,

  /// Application ID for an AWS End User Messaging application.
  final pulumi.Input<String?>? applicationId,

  /// ID for the Analytics Configuration. Conflicts with `applicationArn`.
  final pulumi.Input<String?>? externalId,

  /// ARN of an IAM role that authorizes Amazon Cognito to publish events to AWS End User Messaging analytics. Conflicts with `applicationArn`.
  final pulumi.Input<String?>? roleArn,

  /// If set to `true`, Amazon Cognito will include user data in the events it publishes to AWS End User Messaging analytics.
  final pulumi.Input<bool?>? userDataShared,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': ?applicationArn,
      'applicationId': ?applicationId,
      'externalId': ?externalId,
      'roleArn': ?roleArn,
      'userDataShared': ?userDataShared,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeOptionalInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeOptionalInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeOptionalInput(
        map['externalId'],
        pulumi.decodeString,
      ),
      roleArn: pulumi.decodeOptionalInput(map['roleArn'], pulumi.decodeString),
      userDataShared: pulumi.decodeOptionalInput(
        map['userDataShared'],
        pulumi.decodeBool,
      ),
    );
  }
}
