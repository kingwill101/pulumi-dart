// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ChannelAssociation resources.
class const ChannelAssociationState({
  /// ARN of the channel to associate with the notification configuration. Must match pattern `^arn:aws:(chatbot|consoleapp|notifications-contacts):[a-zA-Z0-9-]*:[0-9]{12}:[a-zA-Z0-9-_.@]+/[a-zA-Z0-9/_.@:-]+$`.
  final pulumi.Input<String?>? arn,

  /// ARN of the notification configuration to associate the channel with.
  final pulumi.Input<String?>? notificationConfigurationArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'notificationConfigurationArn': ?notificationConfigurationArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      notificationConfigurationArn: pulumi.decodeOptionalInput(
        map['notificationConfigurationArn'],
        pulumi.decodeString,
      ),
    );
  }
}
