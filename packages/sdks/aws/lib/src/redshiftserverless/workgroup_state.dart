// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workgroup_config_parameter.dart';
import 'workgroup_endpoint.dart';
import 'workgroup_price_performance_target.dart';

/// Input properties used for looking up and filtering Workgroup resources.
class const WorkgroupState({
  /// ARN of the Redshift Serverless Workgroup.
  final pulumi.Input<String?>? arn,

  /// The base data warehouse capacity of the workgroup in Redshift Processing Units (RPUs).
  final pulumi.Input<int?>? baseCapacity,

  /// An array of parameters to set for more control over a serverless database. See `Config Parameter` below.
  final pulumi.Input<List<WorkgroupConfigParameter>?>? configParameters,

  /// The endpoint that is created from the workgroup. See `Endpoint` below.
  final pulumi.Input<List<WorkgroupEndpoint>?>? endpoints,

  /// Value that specifies whether to turn on enhanced VPC routing, which forces Amazon Redshift Serverless to route traffic through your VPC instead of over the internet.
  final pulumi.Input<bool?>? enhancedVpcRouting,

  /// The maximum data-warehouse capacity Amazon Redshift Serverless uses to serve queries, specified in Redshift Processing Units (RPUs).
  final pulumi.Input<int?>? maxCapacity,

  /// The name of the namespace.
  final pulumi.Input<String?>? namespaceName,

  /// The port number on which the cluster accepts incoming connections.
  final pulumi.Input<int?>? port,

  /// Price-performance scaling for the workgroup. See `Price Performance Target` below.
  final pulumi.Input<WorkgroupPricePerformanceTarget?>? pricePerformanceTarget,

  /// A value that specifies whether the workgroup can be accessed from a public network.
  final pulumi.Input<bool?>? publiclyAccessible,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// An array of security group IDs to associate with the workgroup.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// An array of VPC subnet IDs to associate with the workgroup. When set, must contain at least three subnets spanning three Availability Zones. A minimum number of IP addresses is required and scales with the Base Capacity. For more information, see the following [AWS document](https://docs.aws.amazon.com/redshift/latest/mgmt/serverless-known-issues.html).
  final pulumi.Input<List<String>?>? subnetIds,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The name of the track for the workgroup. If it is `current`, you get the most up-to-date certified release version with the latest features, security updates, and performance enhancements. If it is `trailing`, you will be on the previous certified release. For more information, see the following [AWS document](https://docs.aws.amazon.com/redshift/latest/mgmt/tracks.html).
  final pulumi.Input<String?>? trackName,

  /// The Redshift Workgroup ID.
  final pulumi.Input<String?>? workgroupId,

  /// The name of the workgroup.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? workgroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'baseCapacity': ?baseCapacity,
      'configParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkgroupConfigParameter>,
            List<Map<String, dynamic>>
          >(
            configParameters,
            (value) =>
                pulumi.Input.encodeList<
                  WorkgroupConfigParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'endpoints':
          ?pulumi.Input.mapOptionalInputValue<
            List<WorkgroupEndpoint>,
            List<Map<String, dynamic>>
          >(
            endpoints,
            (value) =>
                pulumi.Input.encodeList<
                  WorkgroupEndpoint,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'enhancedVpcRouting': ?enhancedVpcRouting,
      'maxCapacity': ?maxCapacity,
      'namespaceName': ?namespaceName,
      'port': ?port,
      'pricePerformanceTarget':
          ?pulumi.Input.mapOptionalInputValue<
            WorkgroupPricePerformanceTarget,
            Map<String, dynamic>
          >(pricePerformanceTarget, (value) => value.toMap()),
      'publiclyAccessible': ?publiclyAccessible,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'trackName': ?trackName,
      'workgroupId': ?workgroupId,
      'workgroupName': ?workgroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      baseCapacity: pulumi.decodeOptionalInput(
        map['baseCapacity'],
        pulumi.decodeInt,
      ),
      configParameters: pulumi.decodeOptionalInput(
        map['configParameters'],
        (value) =>
            pulumi.decodeObjectList(value, WorkgroupConfigParameter.fromMap),
      ),
      endpoints: pulumi.decodeOptionalInput(
        map['endpoints'],
        (value) => pulumi.decodeObjectList(value, WorkgroupEndpoint.fromMap),
      ),
      enhancedVpcRouting: pulumi.decodeOptionalInput(
        map['enhancedVpcRouting'],
        pulumi.decodeBool,
      ),
      maxCapacity: pulumi.decodeOptionalInput(
        map['maxCapacity'],
        pulumi.decodeInt,
      ),
      namespaceName: pulumi.decodeOptionalInput(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      pricePerformanceTarget: pulumi.decodeOptionalObjectInput(
        map['pricePerformanceTarget'],
        WorkgroupPricePerformanceTarget.fromMap,
      ),
      publiclyAccessible: pulumi.decodeOptionalInput(
        map['publiclyAccessible'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trackName: pulumi.decodeOptionalInput(
        map['trackName'],
        pulumi.decodeString,
      ),
      workgroupId: pulumi.decodeOptionalInput(
        map['workgroupId'],
        pulumi.decodeString,
      ),
      workgroupName: pulumi.decodeOptionalInput(
        map['workgroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
