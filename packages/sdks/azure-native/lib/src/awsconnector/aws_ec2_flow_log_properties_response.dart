// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'destination_options_model_properties_response.dart';
import 'tag_response.dart';

/// Definition of awsEc2FlowLog
class const AwsEc2FlowLogPropertiesResponse({
  /// The ARN of the IAM role that allows Amazon EC2 to publish flow logs across accounts.
  final pulumi.Input<String?>? deliverCrossAccountRole,

  /// The ARN for the IAM role that permits Amazon EC2 to publish flow logs to a CloudWatch Logs log group in your account. If you specify LogDestinationType as s3 or kinesis-data-firehose, do not specify DeliverLogsPermissionArn or LogGroupName.
  final pulumi.Input<String?>? deliverLogsPermissionArn,

  /// Property destinationOptions
  final pulumi.Input<DestinationOptionsModelPropertiesResponse?>?
  destinationOptions,

  /// The Flow Log ID
  final pulumi.Input<String?>? id,

  /// Specifies the destination to which the flow log data is to be published. Flow log data can be published to a CloudWatch Logs log group, an Amazon S3 bucket, or a Kinesis Firehose stream. The value specified for this parameter depends on the value specified for LogDestinationType.
  final pulumi.Input<String?>? logDestination,

  /// Specifies the type of destination to which the flow log data is to be published. Flow log data can be published to CloudWatch Logs or Amazon S3.
  final pulumi.Input<String?>? logDestinationType,

  /// The fields to include in the flow log record, in the order in which they should appear.
  final pulumi.Input<String?>? logFormat,

  /// The name of a new or existing CloudWatch Logs log group where Amazon EC2 publishes your flow logs. If you specify LogDestinationType as s3 or kinesis-data-firehose, do not specify DeliverLogsPermissionArn or LogGroupName.
  final pulumi.Input<String?>? logGroupName,

  /// The maximum interval of time during which a flow of packets is captured and aggregated into a flow log record. You can specify 60 seconds (1 minute) or 600 seconds (10 minutes).
  final pulumi.Input<int?>? maxAggregationInterval,

  /// The ID of the subnet, network interface, or VPC for which you want to create a flow log.
  final pulumi.Input<String?>? resourceId,

  /// The type of resource for which to create the flow log. For example, if you specified a VPC ID for the ResourceId property, specify VPC for this property.
  final pulumi.Input<String?>? resourceType,

  /// The tags to apply to the flow logs.
  final pulumi.Input<List<TagResponse>?>? tags,

  /// The type of traffic to log. You can log traffic that the resource accepts or rejects, or all traffic.
  final pulumi.Input<String?>? trafficType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deliverCrossAccountRole': ?deliverCrossAccountRole,
      'deliverLogsPermissionArn': ?deliverLogsPermissionArn,
      'destinationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            DestinationOptionsModelPropertiesResponse,
            Map<String, dynamic>
          >(destinationOptions, (value) => value.toMap()),
      'id': ?id,
      'logDestination': ?logDestination,
      'logDestinationType': ?logDestinationType,
      'logFormat': ?logFormat,
      'logGroupName': ?logGroupName,
      'maxAggregationInterval': ?maxAggregationInterval,
      'resourceId': ?resourceId,
      'resourceType': ?resourceType,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'trafficType': ?trafficType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deliverCrossAccountRole: pulumi.decodeOptionalInput(
        map['deliverCrossAccountRole'],
        pulumi.decodeString,
      ),
      deliverLogsPermissionArn: pulumi.decodeOptionalInput(
        map['deliverLogsPermissionArn'],
        pulumi.decodeString,
      ),
      destinationOptions: pulumi.decodeOptionalObjectInput(
        map['destinationOptions'],
        DestinationOptionsModelPropertiesResponse.fromMap,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      logDestination: pulumi.decodeOptionalInput(
        map['logDestination'],
        pulumi.decodeString,
      ),
      logDestinationType: pulumi.decodeOptionalInput(
        map['logDestinationType'],
        pulumi.decodeString,
      ),
      logFormat: pulumi.decodeOptionalInput(
        map['logFormat'],
        pulumi.decodeString,
      ),
      logGroupName: pulumi.decodeOptionalInput(
        map['logGroupName'],
        pulumi.decodeString,
      ),
      maxAggregationInterval: pulumi.decodeOptionalInput(
        map['maxAggregationInterval'],
        pulumi.decodeInt,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeOptionalInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      trafficType: pulumi.decodeOptionalInput(
        map['trafficType'],
        pulumi.decodeString,
      ),
    );
  }
}
