// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_group_instance_maintenance_policy.dart';
import 'get_group_launch_template.dart';
import 'get_group_mixed_instances_policy.dart';
import 'get_group_tag.dart';
import 'get_group_traffic_source.dart';
import 'get_group_warm_pool.dart';

/// Result data returned by getGroup.
class const GetGroupResult({
  /// ARN of the Auto Scaling group.
  final String? arn,

  /// One or more Availability Zones for the group.
  final List<String>? availabilityZones,

  /// Amount of time, in seconds, after a scaling activity completes before another scaling activity can start.
  final int? defaultCooldown,

  /// Desired size of the group.
  final int? desiredCapacity,

  /// Unit of measurement for the value returned for `desiredCapacity`.
  final String? desiredCapacityType,

  /// List of metrics enabled for collection.
  final List<String>? enabledMetrics,

  /// Amount of time, in seconds, that Amazon EC2 Auto Scaling waits before checking the health status of an EC2 instance that has come into service.
  final int? healthCheckGracePeriod,

  /// Service to use for the health checks. The valid values are EC2 and ELB.
  final String? healthCheckType,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Instance maintenance policy for the group.
  final List<GetGroupInstanceMaintenancePolicy>? instanceMaintenancePolicies,

  /// Name of the associated launch configuration.
  final String? launchConfiguration,

  /// List of launch templates along with the overrides.
  final List<GetGroupLaunchTemplate>? launchTemplates,

  /// One or more load balancers associated with the group.
  final List<String>? loadBalancers,

  /// Maximum amount of time, in seconds, that an instance can be in service.
  final int? maxInstanceLifetime,

  /// Maximum size of the group.
  final int? maxSize,

  /// Minimum number of instances to maintain in the warm pool.
  final int? minSize,

  /// List of mixed instances policy objects for the group.
  final List<GetGroupMixedInstancesPolicy>? mixedInstancesPolicies,

  /// Name of the launch template.
  final String? name,

  /// Whether newly launched instances are protected from termination by Amazon EC2 Auto Scaling when scaling in.
  final bool? newInstancesProtectedFromScaleIn,

  /// Name of the placement group into which to launch your instances, if any. For more information, see Placement Groups (http://docs.aws.amazon.com/AWSEC2/latest/UserGuide/placement-groups.html) in the EC2 User Guide.
  final String? placementGroup,

  /// Predicted capacity of the group.
  final int? predictedCapacity,
  final String? region,

  /// ARN of the service-linked role that the Auto Scaling group uses to call other AWS services on your behalf.
  final String? serviceLinkedRoleArn,

  /// Current state of the group when DeleteAutoScalingGroup is in progress.
  final String? status,

  /// List of processes suspended processes for the Auto Scaling group.
  final List<String>? suspendedProcesses,

  /// List of tags for the group.
  final List<GetGroupTag>? tags,

  /// ARNs of the target groups for your load balancer.
  final List<String>? targetGroupArns,

  /// Termination policies for the group.
  final List<String>? terminationPolicies,

  /// Traffic sources.
  final List<GetGroupTrafficSource>? trafficSources,

  /// VPC ID for the group.
  final String? vpcZoneIdentifier,

  /// Current size of the warm pool.
  final int? warmPoolSize,

  /// List of warm pool configuration objects.
  final List<GetGroupWarmPool>? warmPools,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZones': ?availabilityZones,
      'defaultCooldown': ?defaultCooldown,
      'desiredCapacity': ?desiredCapacity,
      'desiredCapacityType': ?desiredCapacityType,
      'enabledMetrics': ?enabledMetrics,
      'healthCheckGracePeriod': ?healthCheckGracePeriod,
      'healthCheckType': ?healthCheckType,
      'id': ?id,
      'instanceMaintenancePolicies': ?switch (instanceMaintenancePolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGroupInstanceMaintenancePolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'launchConfiguration': ?launchConfiguration,
      'launchTemplates': ?switch (launchTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupLaunchTemplate, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'loadBalancers': ?loadBalancers,
      'maxInstanceLifetime': ?maxInstanceLifetime,
      'maxSize': ?maxSize,
      'minSize': ?minSize,
      'mixedInstancesPolicies': ?switch (mixedInstancesPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetGroupMixedInstancesPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'name': ?name,
      'newInstancesProtectedFromScaleIn': ?newInstancesProtectedFromScaleIn,
      'placementGroup': ?placementGroup,
      'predictedCapacity': ?predictedCapacity,
      'region': ?region,
      'serviceLinkedRoleArn': ?serviceLinkedRoleArn,
      'status': ?status,
      'suspendedProcesses': ?suspendedProcesses,
      'tags': ?switch (tags) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupTag, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'targetGroupArns': ?targetGroupArns,
      'terminationPolicies': ?terminationPolicies,
      'trafficSources': ?switch (trafficSources) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupTrafficSource, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'vpcZoneIdentifier': ?vpcZoneIdentifier,
      'warmPoolSize': ?warmPoolSize,
      'warmPools': ?switch (warmPools) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetGroupWarmPool, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      availabilityZones: pulumi.decodeOptional(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultCooldown: pulumi.decodeOptional(
        map['defaultCooldown'],
        pulumi.decodeInt,
      ),
      desiredCapacity: pulumi.decodeOptional(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
      desiredCapacityType: pulumi.decodeOptional(
        map['desiredCapacityType'],
        pulumi.decodeString,
      ),
      enabledMetrics: pulumi.decodeOptional(
        map['enabledMetrics'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      healthCheckGracePeriod: pulumi.decodeOptional(
        map['healthCheckGracePeriod'],
        pulumi.decodeInt,
      ),
      healthCheckType: pulumi.decodeOptional(
        map['healthCheckType'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceMaintenancePolicies: pulumi.decodeOptional(
        map['instanceMaintenancePolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupInstanceMaintenancePolicy.fromMap,
        ),
      ),
      launchConfiguration: pulumi.decodeOptional(
        map['launchConfiguration'],
        pulumi.decodeString,
      ),
      launchTemplates: pulumi.decodeOptional(
        map['launchTemplates'],
        (value) =>
            pulumi.decodeObjectList(value, GetGroupLaunchTemplate.fromMap),
      ),
      loadBalancers: pulumi.decodeOptional(
        map['loadBalancers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxInstanceLifetime: pulumi.decodeOptional(
        map['maxInstanceLifetime'],
        pulumi.decodeInt,
      ),
      maxSize: pulumi.decodeOptional(map['maxSize'], pulumi.decodeInt),
      minSize: pulumi.decodeOptional(map['minSize'], pulumi.decodeInt),
      mixedInstancesPolicies: pulumi.decodeOptional(
        map['mixedInstancesPolicies'],
        (value) => pulumi.decodeObjectList(
          value,
          GetGroupMixedInstancesPolicy.fromMap,
        ),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      newInstancesProtectedFromScaleIn: pulumi.decodeOptional(
        map['newInstancesProtectedFromScaleIn'],
        pulumi.decodeBool,
      ),
      placementGroup: pulumi.decodeOptional(
        map['placementGroup'],
        pulumi.decodeString,
      ),
      predictedCapacity: pulumi.decodeOptional(
        map['predictedCapacity'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      serviceLinkedRoleArn: pulumi.decodeOptional(
        map['serviceLinkedRoleArn'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      suspendedProcesses: pulumi.decodeOptional(
        map['suspendedProcesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, GetGroupTag.fromMap),
      ),
      targetGroupArns: pulumi.decodeOptional(
        map['targetGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      terminationPolicies: pulumi.decodeOptional(
        map['terminationPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trafficSources: pulumi.decodeOptional(
        map['trafficSources'],
        (value) =>
            pulumi.decodeObjectList(value, GetGroupTrafficSource.fromMap),
      ),
      vpcZoneIdentifier: pulumi.decodeOptional(
        map['vpcZoneIdentifier'],
        pulumi.decodeString,
      ),
      warmPoolSize: pulumi.decodeOptional(
        map['warmPoolSize'],
        pulumi.decodeInt,
      ),
      warmPools: pulumi.decodeOptional(
        map['warmPools'],
        (value) => pulumi.decodeObjectList(value, GetGroupWarmPool.fromMap),
      ),
    );
  }
}
