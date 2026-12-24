// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_endpoint_connection_notification_vpc_endpoint_connection_notification_args_doc}
/// The set of arguments for VpcEndpointConnectionNotification.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_endpoint_connection_notification_vpc_endpoint_connection_notification_args_doc}
class const VpcEndpointConnectionNotificationArgs({
  /// One or more endpoint [events](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateVpcEndpointConnectionNotification.html#API_CreateVpcEndpointConnectionNotification_RequestParameters) for which to receive notifications.
  required final pulumi.Input<List<String>> connectionEvents,

  /// ARN of the SNS topic for the notifications.
  required final pulumi.Input<String> connectionNotificationArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID of the VPC Endpoint to receive notifications for.
  final pulumi.Input<String?>? vpcEndpointId,

  /// ID of the VPC Endpoint Service to receive notifications for.
  ///
  /// &gt; **NOTE:** One of `vpcEndpointServiceId` or `vpcEndpointId` must be specified.
  final pulumi.Input<String?>? vpcEndpointServiceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionEvents': connectionEvents,
      'connectionNotificationArn': connectionNotificationArn,
      'region': ?region,
      'vpcEndpointId': ?vpcEndpointId,
      'vpcEndpointServiceId': ?vpcEndpointServiceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionEvents: pulumi.decodeInput(
        map['connectionEvents'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionNotificationArn: pulumi.decodeInput(
        map['connectionNotificationArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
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
