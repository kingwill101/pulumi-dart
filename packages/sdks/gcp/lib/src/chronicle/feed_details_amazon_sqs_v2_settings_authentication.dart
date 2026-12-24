// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_amazon_sqs_v2_settings_authentication_aws_iam_role_auth.dart';
import 'feed_details_amazon_sqs_v2_settings_authentication_sqs_v2_access_key_secret_auth.dart';

class const FeedDetailsAmazonSqsV2SettingsAuthentication({
  /// AWS IAM Role Auth for SQS V2.
  /// Structure is documented below.
  required final pulumi.Input<
    FeedDetailsAmazonSqsV2SettingsAuthenticationAwsIamRoleAuth
  >
  awsIamRoleAuth,

  /// SQS V2 access key and secret auth.
  /// Structure is documented below.
  required final pulumi.Input<
    FeedDetailsAmazonSqsV2SettingsAuthenticationSqsV2AccessKeySecretAuth
  >
  sqsV2AccessKeySecretAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsIamRoleAuth':
          pulumi.Input.mapInputValue<
            FeedDetailsAmazonSqsV2SettingsAuthenticationAwsIamRoleAuth,
            Map<String, dynamic>
          >(awsIamRoleAuth, (value) => value.toMap()),
      'sqsV2AccessKeySecretAuth':
          pulumi.Input.mapInputValue<
            FeedDetailsAmazonSqsV2SettingsAuthenticationSqsV2AccessKeySecretAuth,
            Map<String, dynamic>
          >(sqsV2AccessKeySecretAuth, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsIamRoleAuth: pulumi.decodeObjectInput(
        map['awsIamRoleAuth'],
        FeedDetailsAmazonSqsV2SettingsAuthenticationAwsIamRoleAuth.fromMap,
      ),
      sqsV2AccessKeySecretAuth: pulumi.decodeObjectInput(
        map['sqsV2AccessKeySecretAuth'],
        FeedDetailsAmazonSqsV2SettingsAuthenticationSqsV2AccessKeySecretAuth
            .fromMap,
      ),
    );
  }
}
