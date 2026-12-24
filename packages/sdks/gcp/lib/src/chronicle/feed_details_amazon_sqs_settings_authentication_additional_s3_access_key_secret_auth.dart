// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAmazonSqsSettingsAuthenticationAdditionalS3AccessKeySecretAuth({
  /// Access key ID.
  final pulumi.Input<String?>? accessKeyId,

  /// Secret access key.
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
