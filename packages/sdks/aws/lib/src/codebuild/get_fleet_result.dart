// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_fleet_compute_configuration.dart';
import 'get_fleet_scaling_configuration.dart';
import 'get_fleet_status.dart';
import 'get_fleet_vpc_config.dart';

/// Result data returned by getFleet.
class const GetFleetResult({
  /// ARN of the Fleet.
  final String? arn,

  /// Number of machines allocated to the ﬂeet.
  final int? baseCapacity,

  /// Compute configuration of the compute fleet.
  final List<GetFleetComputeConfiguration>? computeConfigurations,

  /// Compute resources the compute fleet uses.
  final String? computeType,

  /// Creation time of the fleet.
  final String? created,

  /// Environment type of the compute fleet.
  final String? environmentType,

  /// The service role associated with the compute fleet.
  final String? fleetServiceRole,

  /// ARN of the Fleet.
  final String? id,

  /// AMI of the compute fleet.
  final String? imageId,

  /// Last modification time of the fleet.
  final String? lastModified,
  final String? name,

  /// Overflow behavior for compute fleet.
  final String? overflowBehavior,
  final String? region,

  /// Nested attribute containing information about the scaling configuration.
  final List<GetFleetScalingConfiguration>? scalingConfigurations,

  /// Nested attribute containing information about the current status of the fleet.
  final List<GetFleetStatus>? statuses,

  /// Mapping of Key-Value tags for the resource.
  final Map<String, String>? tags,

  /// Nested attribute containing information about the VPC configuration.
  final List<GetFleetVpcConfig>? vpcConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'baseCapacity': ?baseCapacity,
      'computeConfigurations': ?switch (computeConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFleetComputeConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'computeType': ?computeType,
      'created': ?created,
      'environmentType': ?environmentType,
      'fleetServiceRole': ?fleetServiceRole,
      'id': ?id,
      'imageId': ?imageId,
      'lastModified': ?lastModified,
      'name': ?name,
      'overflowBehavior': ?overflowBehavior,
      'region': ?region,
      'scalingConfigurations': ?switch (scalingConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFleetScalingConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'statuses': ?switch (statuses) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFleetStatus, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'tags': ?tags,
      'vpcConfigs': ?switch (vpcConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFleetVpcConfig, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      baseCapacity: pulumi.decodeOptional(
        map['baseCapacity'],
        pulumi.decodeInt,
      ),
      computeConfigurations: pulumi.decodeOptional(
        map['computeConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFleetComputeConfiguration.fromMap,
        ),
      ),
      computeType: pulumi.decodeOptional(
        map['computeType'],
        pulumi.decodeString,
      ),
      created: pulumi.decodeOptional(map['created'], pulumi.decodeString),
      environmentType: pulumi.decodeOptional(
        map['environmentType'],
        pulumi.decodeString,
      ),
      fleetServiceRole: pulumi.decodeOptional(
        map['fleetServiceRole'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      imageId: pulumi.decodeOptional(map['imageId'], pulumi.decodeString),
      lastModified: pulumi.decodeOptional(
        map['lastModified'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      overflowBehavior: pulumi.decodeOptional(
        map['overflowBehavior'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      scalingConfigurations: pulumi.decodeOptional(
        map['scalingConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFleetScalingConfiguration.fromMap,
        ),
      ),
      statuses: pulumi.decodeOptional(
        map['statuses'],
        (value) => pulumi.decodeObjectList(value, GetFleetStatus.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfigs: pulumi.decodeOptional(
        map['vpcConfigs'],
        (value) => pulumi.decodeObjectList(value, GetFleetVpcConfig.fromMap),
      ),
    );
  }
}
