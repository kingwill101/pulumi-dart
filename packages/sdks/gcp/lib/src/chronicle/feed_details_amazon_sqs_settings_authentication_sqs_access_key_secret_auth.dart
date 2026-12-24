// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FeedDetailsAmazonSqsSettingsAuthenticationSqsAccessKeySecretAuth({
  /// Access key ID.
  final pulumi.Input<String?>? accessKeyId,

  /// Secret access key.
  /// **Note**: This property is sensitive and will not be displayed in the plan.
  ///
  /// &lt;a name="nestedDetailsAmazonSqsV2Settings"&gt;&lt;/a&gt;The `amazonSqsV2Settings` block supports:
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
