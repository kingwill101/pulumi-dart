// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAmazonS3V2SettingsAuthenticationAccessKeySecretAuth({
  /// Access Key ID for an AWS account (a 20-character, alphanumeric string).
  required final pulumi.Input<String> accessKeyId,

  /// Secret Access Key for an AWS account (a 40-character string).
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  required final pulumi.Input<String> secretAccessKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'secretAccessKey': secretAccessKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
    );
  }
}
