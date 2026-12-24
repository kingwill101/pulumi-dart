// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_aws_iam_settings_authentication.dart';

class const FeedDetailsAwsIamSettings({
  /// Supported AWS IAM api type.
  /// Possible values:
  /// USERS
  /// ROLES
  /// GROUPS
  final pulumi.Input<String?>? apiType,

  /// Info for username and secret based authentication.
  /// Structure is documented below.
  final pulumi.Input<FeedDetailsAwsIamSettingsAuthentication?>? authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiType': ?apiType,
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAwsIamSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiType: pulumi.decodeOptionalInput(map['apiType'], pulumi.decodeString),
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsAwsIamSettingsAuthentication.fromMap,
      ),
    );
  }
}
