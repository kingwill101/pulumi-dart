// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAmazonSqsV2SettingsAuthenticationSqsV2AccessKeySecretAuth({
  /// Access key ID of the S3 bucket.  Ex: AKIABCDEFGHIJKL.
  final pulumi.Input<String?>? accessKeyId,

  /// Secret access key to access the S3 bucket.
  final pulumi.Input<String?>? secretAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'secretAccessKey': ?secretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
