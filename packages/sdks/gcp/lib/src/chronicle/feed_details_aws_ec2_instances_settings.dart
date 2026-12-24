// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'feed_details_aws_ec2_instances_settings_authentication.dart';

class const FeedDetailsAwsEc2InstancesSettings({
  /// Info for username and secret based authentication.
  final pulumi.Input<FeedDetailsAwsEc2InstancesSettingsAuthentication?>?
  authentication,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authentication':
          ?pulumi.Input.mapOptionalInputValue<
            FeedDetailsAwsEc2InstancesSettingsAuthentication,
            Map<String, dynamic>
          >(authentication, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authentication: pulumi.decodeOptionalObjectInput(
        map['authentication'],
        FeedDetailsAwsEc2InstancesSettingsAuthentication.fromMap,
      ),
    );
  }
}
