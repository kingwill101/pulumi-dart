// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering VpcEndpointConnectionNotification resources.
class const VpcEndpointConnectionNotificationState({
  /// One or more endpoint [events](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVpcEndpointConnectionNotification.html#API_CreateVpcEndpointConnectionNotification_RequestParameters) for which to receive notifications.
  final pulumi.Input<List<String>?>? connectionEvents,

  /// ARN of the SNS topic for the notifications.
  final pulumi.Input<String?>? connectionNotificationArn,

  /// Type of notification.
  final pulumi.Input<String?>? notificationType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// State of the notification.
  final pulumi.Input<String?>? state,

  /// ID of the VPC Endpoint to receive notifications for.
  final pulumi.Input<String?>? vpcEndpointId,

  /// ID of the VPC Endpoint Service to receive notifications for.
  ///
  /// &gt; **NOTE:** One of `vpcEndpointServiceId` or `vpcEndpointId` must be specified.
  final pulumi.Input<String?>? vpcEndpointServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionEvents': ?connectionEvents,
      'connectionNotificationArn': ?connectionNotificationArn,
      'notificationType': ?notificationType,
      'region': ?region,
      'state': ?state,
      'vpcEndpointId': ?vpcEndpointId,
      'vpcEndpointServiceId': ?vpcEndpointServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionEvents: pulumi.decodeOptionalInput(
        map['connectionEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionNotificationArn: pulumi.decodeOptionalInput(
        map['connectionNotificationArn'],
        pulumi.decodeString,
      ),
      notificationType: pulumi.decodeOptionalInput(
        map['notificationType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      vpcEndpointId: pulumi.decodeOptionalInput(
        map['vpcEndpointId'],
        pulumi.decodeString,
      ),
      vpcEndpointServiceId: pulumi.decodeOptionalInput(
        map['vpcEndpointServiceId'],
        pulumi.decodeString,
      ),
    );
  }
}
