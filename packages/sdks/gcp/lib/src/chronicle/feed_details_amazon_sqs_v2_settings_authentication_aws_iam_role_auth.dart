// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAmazonSqsV2SettingsAuthenticationAwsIamRoleAuth({
  /// AWS IAM Role for Identity Federation.
  final pulumi.Input<String?>? awsIamRoleArn,

  /// Subject ID to use for SQS.
  ///
  /// &lt;a name="nestedDetailsAmazonSqsV2SettingsAuthenticationSqsV2AccessKeySecretAuth"&gt;&lt;/a&gt;The `sqsV2AccessKeySecretAuth` block supports:
  final pulumi.Input<String?>? subjectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIamRoleArn': ?awsIamRoleArn,
      'subjectId': ?subjectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIamRoleArn: pulumi.decodeOptionalInput(
        map['awsIamRoleArn'],
        pulumi.decodeString,
      ),
      subjectId: pulumi.decodeOptionalInput(
        map['subjectId'],
        pulumi.decodeString,
      ),
    );
  }
}
