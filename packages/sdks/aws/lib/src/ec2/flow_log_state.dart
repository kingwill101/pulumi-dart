// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_log_destination_options.dart';
import 'flow_log_tag_field_specification.dart';

/// Input properties used for looking up and filtering FlowLog resources.
class const FlowLogState({
  /// ARN of the Flow Log.
  final pulumi.Input<String?>? arn,

  /// ARN of the IAM role in the destination account used for cross-account delivery of flow logs.
  final pulumi.Input<String?>? deliverCrossAccountRole,

  /// Destination options for a flow log. More details below.
  final pulumi.Input<FlowLogDestinationOptions?>? destinationOptions,

  /// Elastic Network Interface ID to attach to.
  final pulumi.Input<String?>? eniId,

  /// ARN of the IAM role used to post flow logs. Corresponds to `DeliverLogsPermissionArn` in the [AWS API](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_CreateFlowLogs.html).
  final pulumi.Input<String?>? iamRoleArn,

  /// ARN of the logging destination.
  final pulumi.Input<String?>? logDestination,

  /// Logging destination type. Valid values: `cloud-watch-logs`, `s3`, `kinesis-data-firehose`. Default: `cloud-watch-logs`.
  final pulumi.Input<String?>? logDestinationType,

  /// Fields to include in the flow log record. Accepted format example: `"$${interface-id} $${srcaddr} $${dstaddr} $${srcport} $${dstport}"`.
  final pulumi.Input<String?>? logFormat,

  /// Maximum interval of time during which a flow of packets is captured and aggregated into a flow log record. Valid Values: `60` seconds (1 minute) or `600` seconds (10 minutes). Default: `600`. When `transitGatewayId` or `transitGatewayAttachmentId` is specified, `maxAggregationInterval` *must* be 60 seconds (1 minute).
  final pulumi.Input<int?>? maxAggregationInterval,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Regional NAT Gateway ID to attach to.
  final pulumi.Input<String?>? regionalNatGatewayId,

  /// Subnet ID to attach to.
  final pulumi.Input<String?>? subnetId,

  /// Tag configuration for the Flow Logs Amazon EC2 Tags feature fields (e.g., `$${instance-tag}`) used in `logFormat`. More details below.
  final pulumi.Input<List<FlowLogTagFieldSpecification>?>?
  tagFieldSpecifications,

  /// Key-value map of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Type of traffic to capture. Valid values: `ACCEPT`,`REJECT`, `ALL`. Required if `eniId`, `regionalNatGatewayId`, `subnetId`, or `vpcId` is specified.
  final pulumi.Input<String?>? trafficType,

  /// Transit Gateway Attachment ID to attach to.
  final pulumi.Input<String?>? transitGatewayAttachmentId,

  /// Transit Gateway ID to attach to.
  final pulumi.Input<String?>? transitGatewayId,

  /// VPC ID to attach to.
  ///
  /// &gt; **NOTE:** One of `eniId`, `regionalNatGatewayId`, `subnetId`, `transitGatewayId`, `transitGatewayAttachmentId`, or `vpcId` must be specified.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'deliverCrossAccountRole': ?deliverCrossAccountRole,
      'destinationOptions':
          ?pulumi.Input.mapOptionalInputValue<
            FlowLogDestinationOptions,
            Map<String, dynamic>
          >(destinationOptions, (value) => value.toMap()),
      'eniId': ?eniId,
      'iamRoleArn': ?iamRoleArn,
      'logDestination': ?logDestination,
      'logDestinationType': ?logDestinationType,
      'logFormat': ?logFormat,
      'maxAggregationInterval': ?maxAggregationInterval,
      'region': ?region,
      'regionalNatGatewayId': ?regionalNatGatewayId,
      'subnetId': ?subnetId,
      'tagFieldSpecifications':
          ?pulumi.Input.mapOptionalInputValue<
            List<FlowLogTagFieldSpecification>,
            List<Map<String, dynamic>>
          >(
            tagFieldSpecifications,
            (value) =>
                pulumi.Input.encodeList<
                  FlowLogTagFieldSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'trafficType': ?trafficType,
      'transitGatewayAttachmentId': ?transitGatewayAttachmentId,
      'transitGatewayId': ?transitGatewayId,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      deliverCrossAccountRole: pulumi.decodeOptionalInput(
        map['deliverCrossAccountRole'],
        pulumi.decodeString,
      ),
      destinationOptions: pulumi.decodeOptionalObjectInput(
        map['destinationOptions'],
        FlowLogDestinationOptions.fromMap,
      ),
      eniId: pulumi.decodeOptionalInput(map['eniId'], pulumi.decodeString),
      iamRoleArn: pulumi.decodeOptionalInput(
        map['iamRoleArn'],
        pulumi.decodeString,
      ),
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
      maxAggregationInterval: pulumi.decodeOptionalInput(
        map['maxAggregationInterval'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      regionalNatGatewayId: pulumi.decodeOptionalInput(
        map['regionalNatGatewayId'],
        pulumi.decodeString,
      ),
      subnetId: pulumi.decodeOptionalInput(
        map['subnetId'],
        pulumi.decodeString,
      ),
      tagFieldSpecifications: pulumi.decodeOptionalInput(
        map['tagFieldSpecifications'],
        (value) => pulumi.decodeObjectList(
          value,
          FlowLogTagFieldSpecification.fromMap,
        ),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficType: pulumi.decodeOptionalInput(
        map['trafficType'],
        pulumi.decodeString,
      ),
      transitGatewayAttachmentId: pulumi.decodeOptionalInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayId: pulumi.decodeOptionalInput(
        map['transitGatewayId'],
        pulumi.decodeString,
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
