// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const UserPoolSmsConfiguration({
  /// External ID used in IAM role trust relationships. For more information about using external IDs, see [How to Use an External ID When Granting Access to Your AWS Resources to a Third Party](http://docs.aws.amazon.com/IAM/latest/UserGuide/id_roles_create_for-user_externalid.html).
  required final pulumi.Input<String> externalId,

  /// ARN of the Amazon SNS caller. This is usually the IAM role that you've given Cognito permission to assume.
  required final pulumi.Input<String> snsCallerArn,

  /// The AWS Region to use with Amazon SNS integration. You can choose the same Region as your user pool, or a supported Legacy Amazon SNS alternate Region. Amazon Cognito resources in the Asia Pacific (Seoul) AWS Region must use your Amazon SNS configuration in the Asia Pacific (Tokyo) Region. For more information, see [SMS message settings for Amazon Cognito user pools](https://docs.aws.amazon.com/cognito/latest/developerguide/user-pool-sms-settings.html).
  final pulumi.Input<String?>? snsRegion,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'externalId': externalId,
      'snsCallerArn': snsCallerArn,
      'snsRegion': ?snsRegion,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      externalId: pulumi.decodeInput(map['externalId'], pulumi.decodeString),
      snsCallerArn: pulumi.decodeInput(
        map['snsCallerArn'],
        pulumi.decodeString,
      ),
      snsRegion: pulumi.decodeOptionalInput(
        map['snsRegion'],
        pulumi.decodeString,
      ),
    );
  }
}
