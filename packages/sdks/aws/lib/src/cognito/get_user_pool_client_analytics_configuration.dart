// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetUserPoolClientAnalyticsConfiguration({
  /// (Optional) Application ARN for an AWS End User Messaging application. Conflicts with `externalId` and `roleArn`.
  required final pulumi.Input<String> applicationArn,

  /// (Optional) Application ID for an AWS End User Messaging application.
  required final pulumi.Input<String> applicationId,

  /// (Optional) ID for the Analytics Configuration. Conflicts with `applicationArn`.
  required final pulumi.Input<String> externalId,

  /// (Optional) ARN of an IAM role that authorizes Amazon Cognito to publish events to AWS End User Messaging analytics. Conflicts with `applicationArn`.
  required final pulumi.Input<String> roleArn,

  /// (Optional) If set to `true`, Amazon Cognito will include user data in the events it publishes to AWS End User Messaging analytics.
  required final pulumi.Input<bool> userDataShared,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationArn': applicationArn,
      'applicationId': applicationId,
      'externalId': externalId,
      'roleArn': roleArn,
      'userDataShared': userDataShared,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationArn: pulumi.decodeInput(
        map['applicationArn'],
        pulumi.decodeString,
      ),
      applicationId: pulumi.decodeInput(
        map['applicationId'],
        pulumi.decodeString,
      ),
      externalId: pulumi.decodeInput(map['externalId'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
      userDataShared: pulumi.decodeInput(
        map['userDataShared'],
        pulumi.decodeBool,
      ),
    );
  }
}
