// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_availability_zone_distribution.dart';
import 'group_capacity_reservation_specification.dart';
import 'group_initial_lifecycle_hook.dart';
import 'group_instance_lifecycle_policy.dart';
import 'group_instance_maintenance_policy.dart';
import 'group_instance_refresh.dart';
import 'group_launch_template.dart';
import 'group_mixed_instances_policy.dart';
import 'group_tag.dart';
import 'group_traffic_source.dart';
import 'group_warm_pool.dart';
import 'metric.dart';

/// Input properties used for looking up and filtering Group resources.
class const GroupState({
  /// ARN for this Auto Scaling group
  final pulumi.Input<String?>? arn,

  /// The instance capacity distribution across Availability Zones. See `availabilityZoneDistribution` Block below for more details.
  final pulumi.Input<GroupAvailabilityZoneDistribution?>?
  availabilityZoneDistribution,

  /// A list of Availability Zones where instances in the Auto Scaling group can be created. Used for launching into the default VPC subnet in each Availability Zone when not using the `vpcZoneIdentifier` attribute, or for attaching a network interface when an existing network interface ID is specified in a launch template. Conflicts with `vpcZoneIdentifier`.
  final pulumi.Input<List<String>?>? availabilityZones,

  /// Whether capacity rebalance is enabled. Otherwise, capacity rebalance is disabled.
  final pulumi.Input<bool?>? capacityRebalance,

  /// The capacity reservation specification for the Auto Scaling group allows you to prioritize launching into On-Demand Capacity Reservations. See `capacityReservationSpecification` Block below for more details.
  final pulumi.Input<GroupCapacityReservationSpecification?>?
  capacityReservationSpecification,

  /// Reserved.
  final pulumi.Input<String?>? context,

  /// Amount of time, in seconds, after a scaling activity completes before another scaling activity can start.
  final pulumi.Input<int?>? defaultCooldown,

  /// Amount of time, in seconds, until a newly launched instance can contribute to the Amazon CloudWatch metrics. This delay lets an instance finish initializing before Amazon EC2 Auto Scaling aggregates instance metrics, resulting in more reliable usage data. Set this value equal to the amount of time that it takes for resource consumption to become stable after an instance reaches the InService state. (See [Set the default instance warmup for an Auto Scaling group](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-default-instance-warmup.html))
  final pulumi.Input<int?>? defaultInstanceWarmup,

  /// Number of Amazon EC2 instances that
  /// should be running in the group. (See also Waiting for
  /// Capacity below.)
  final pulumi.Input<int?>? desiredCapacity,

  /// The unit of measurement for the value specified for `desiredCapacity`. Supported for attribute-based instance type selection only. Valid values: `"units"`, `"vcpu"`, `"memory-mib"`.
  final pulumi.Input<String?>? desiredCapacityType,

  /// List of metrics to collect. The allowed values are defined by the [underlying AWS API](https://docs.aws.amazon.com/autoscaling/ec2/APIReference/API_EnableMetricsCollection.html).
  final pulumi.Input<List<Metric>?>? enabledMetrics,

  /// Allows deleting the Auto Scaling group without waiting
  /// for all instances in the pool to terminate. You can force an Auto Scaling group to delete
  /// even if it's in the process of scaling a resource. Normally, this provider
  /// drains all the instances before deleting the group. This bypasses that
  /// behavior and potentially leaves resources dangling.
  final pulumi.Input<bool?>? forceDelete,

  /// Allows deleting the Auto Scaling group without waiting for all instances in the warm pool to terminate.
  final pulumi.Input<bool?>? forceDeleteWarmPool,

  /// Time (in seconds) after instance comes into service before checking health.
  final pulumi.Input<int?>? healthCheckGracePeriod,

  /// "EC2" or "ELB". Controls how health checking is done.
  final pulumi.Input<String?>? healthCheckType,

  /// Whether to ignore failed [Auto Scaling scaling activities](https://docs.aws.amazon.com/autoscaling/ec2/userguide/as-verify-scaling-activity.html) while waiting for capacity. The default is `false` -- failed scaling activities cause errors to be returned.
  final pulumi.Input<bool?>? ignoreFailedScalingActivities,

  /// One or more
  /// [Lifecycle Hooks](http://docs.aws.amazon.com/autoscaling/latest/userguide/lifecycle-hooks.html)
  /// to attach to the Auto Scaling group **before** instances are launched. The
  /// syntax is exactly the same as the separate
  /// `aws.autoscaling.LifecycleHook`
  /// resource, without the `autoscalingGroupName` attribute. Please note that this will only work when creating
  /// a new Auto Scaling group. For all other use-cases, please use `aws.autoscaling.LifecycleHook` resource.
  final pulumi.Input<List<GroupInitialLifecycleHook>?>? initialLifecycleHooks,

  /// If this block is configured, adds an instance lifecycle policy to the specified Auto Scaling group. Defined below.
  final pulumi.Input<GroupInstanceLifecyclePolicy?>? instanceLifecyclePolicy,

  /// If this block is configured, add a instance maintenance policy to the specified Auto Scaling group. Defined below.
  final pulumi.Input<GroupInstanceMaintenancePolicy?>?
  instanceMaintenancePolicy,

  /// If this block is configured, start an
  /// [Instance Refresh](https://docs.aws.amazon.com/autoscaling/ec2/userguide/asg-instance-refresh.html)
  /// when this Auto Scaling group is updated. Defined below.
  final pulumi.Input<GroupInstanceRefresh?>? instanceRefresh,

  /// Name of the launch configuration to use.
  final pulumi.Input<dynamic>? launchConfiguration,

  /// Nested argument with Launch template specification to use to launch instances. See `launchTemplate` Block below for more details.
  final pulumi.Input<GroupLaunchTemplate?>? launchTemplate,

  /// List of elastic load balancer names to add to the Auto Scaling
  /// group names. Only valid for classic load balancers. For ALBs, use `targetGroupArns` instead. To remove all load balancer attachments an empty list should be specified.
  final pulumi.Input<List<String>?>? loadBalancers,

  /// Maximum amount of time, in seconds, that an instance can be in service, values must be either equal to 0 or between 86400 and 31536000 seconds.
  final pulumi.Input<int?>? maxInstanceLifetime,

  /// Maximum size of the Auto Scaling group.
  final pulumi.Input<int?>? maxSize,

  /// Granularity to associate with the metrics to collect. The only valid value is `1Minute`. Default is `1Minute`.
  final pulumi.Input<dynamic>? metricsGranularity,

  /// Setting this causes Pulumi to wait for
  /// this number of instances from this Auto Scaling group to show up healthy in the
  /// ELB only on creation. Updates will not wait on ELB instance number changes.
  /// (See also Waiting for Capacity below.)
  final pulumi.Input<int?>? minElbCapacity,

  /// Minimum size of the Auto Scaling group.
  /// (See also Waiting for Capacity below.)
  final pulumi.Input<int?>? minSize,

  /// Configuration block containing settings to define launch targets for Auto Scaling groups. See `mixedInstancesPolicy` Block below for more details.
  final pulumi.Input<GroupMixedInstancesPolicy?>? mixedInstancesPolicy,

  /// Name of the Auto Scaling group. By default generated by Pulumi. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified
  /// prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Name of the placement group into which you'll launch your instances, if any.
  final pulumi.Input<dynamic>? placementGroup,

  /// Predicted capacity of the group.
  final pulumi.Input<int?>? predictedCapacity,

  /// Whether newly launched instances
  /// are automatically protected from termination by Amazon EC2 Auto Scaling when
  /// scaling in. For more information about preventing instances from terminating
  /// on scale in, see [Using instance scale-in protection](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-instance-protection.html)
  /// in the Amazon EC2 Auto Scaling User Guide.
  final pulumi.Input<bool?>? protectFromScaleIn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the service-linked role that the ASG will use to call other AWS services
  final pulumi.Input<String?>? serviceLinkedRoleArn,

  /// List of processes to suspend for the Auto Scaling group. The allowed values are `Launch`, `Terminate`, `HealthCheck`, `ReplaceUnhealthy`, `AZRebalance`, `AlarmNotification`, `ScheduledActions`, `AddToLoadBalancer`, `InstanceRefresh`.
  /// Note that if you suspend either the `Launch` or `Terminate` process types, it can prevent your Auto Scaling group from functioning properly.
  final pulumi.Input<List<String>?>? suspendedProcesses,

  /// Configuration block(s) containing resource tags. See `tag` Block below for more details.
  final pulumi.Input<List<GroupTag>?>? tags,

  /// Set of `aws.lb.TargetGroup` ARNs, for use with Application or Network Load Balancing. To remove all target group attachments an empty list should be specified.
  final pulumi.Input<List<String>?>? targetGroupArns,

  /// List of policies to decide how the instances in the Auto Scaling group should be terminated. The allowed values are `OldestInstance`, `NewestInstance`, `OldestLaunchConfiguration`, `ClosestToNextInstanceHour`, `OldestLaunchTemplate`, `AllocationStrategy`, `Default`. Additionally, the ARN of a Lambda function can be specified for custom termination policies.
  final pulumi.Input<List<String>?>? terminationPolicies,

  /// Attaches one or more traffic sources to the specified Auto Scaling group.
  final pulumi.Input<List<GroupTrafficSource>?>? trafficSources,

  /// List of subnet IDs to launch resources in. Subnets automatically determine which availability zones the group will reside. Conflicts with `availabilityZones`.
  final pulumi.Input<List<String>?>? vpcZoneIdentifiers,

  /// Maximum
  /// [duration](https://golang.org/pkg/time/#ParseDuration) that the provider should
  /// wait for ASG instances to be healthy before timing out. (See also Waiting
  /// for Capacity below.) Setting this to "0" causes
  /// the provider to skip all Capacity Waiting behavior.
  final pulumi.Input<String?>? waitForCapacityTimeout,

  /// Setting this will cause Pulumi to wait
  /// for exactly this number of healthy instances from this Auto Scaling group in
  /// all attached load balancers on both create and update operations. (Takes
  /// precedence over `minElbCapacity` behavior.)
  /// (See also Waiting for Capacity below.)
  final pulumi.Input<int?>? waitForElbCapacity,

  /// If this block is configured, add a [Warm Pool](https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-warm-pools.html)
  /// to the specified Auto Scaling group. Defined below
  final pulumi.Input<GroupWarmPool?>? warmPool,

  /// Current size of the warm pool.
  final pulumi.Input<int?>? warmPoolSize,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'availabilityZoneDistribution':
          ?pulumi.Input.mapOptionalInputValue<
            GroupAvailabilityZoneDistribution,
            Map<String, dynamic>
          >(availabilityZoneDistribution, (value) => value.toMap()),
      'availabilityZones': ?availabilityZones,
      'capacityRebalance': ?capacityRebalance,
      'capacityReservationSpecification':
          ?pulumi.Input.mapOptionalInputValue<
            GroupCapacityReservationSpecification,
            Map<String, dynamic>
          >(capacityReservationSpecification, (value) => value.toMap()),
      'context': ?context,
      'defaultCooldown': ?defaultCooldown,
      'defaultInstanceWarmup': ?defaultInstanceWarmup,
      'desiredCapacity': ?desiredCapacity,
      'desiredCapacityType': ?desiredCapacityType,
      'enabledMetrics':
          ?pulumi.Input.mapOptionalInputValue<List<Metric>, List<String>>(
            enabledMetrics,
            (value) => pulumi.Input.encodeList<Metric, String>(
              value,
              (value) => value.wireValue,
            ),
          ),
      'forceDelete': ?forceDelete,
      'forceDeleteWarmPool': ?forceDeleteWarmPool,
      'healthCheckGracePeriod': ?healthCheckGracePeriod,
      'healthCheckType': ?healthCheckType,
      'ignoreFailedScalingActivities': ?ignoreFailedScalingActivities,
      'initialLifecycleHooks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupInitialLifecycleHook>,
            List<Map<String, dynamic>>
          >(
            initialLifecycleHooks,
            (value) =>
                pulumi.Input.encodeList<
                  GroupInitialLifecycleHook,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceLifecyclePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInstanceLifecyclePolicy,
            Map<String, dynamic>
          >(instanceLifecyclePolicy, (value) => value.toMap()),
      'instanceMaintenancePolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInstanceMaintenancePolicy,
            Map<String, dynamic>
          >(instanceMaintenancePolicy, (value) => value.toMap()),
      'instanceRefresh':
          ?pulumi.Input.mapOptionalInputValue<
            GroupInstanceRefresh,
            Map<String, dynamic>
          >(instanceRefresh, (value) => value.toMap()),
      'launchConfiguration': ?launchConfiguration,
      'launchTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            GroupLaunchTemplate,
            Map<String, dynamic>
          >(launchTemplate, (value) => value.toMap()),
      'loadBalancers': ?loadBalancers,
      'maxInstanceLifetime': ?maxInstanceLifetime,
      'maxSize': ?maxSize,
      'metricsGranularity': ?metricsGranularity,
      'minElbCapacity': ?minElbCapacity,
      'minSize': ?minSize,
      'mixedInstancesPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            GroupMixedInstancesPolicy,
            Map<String, dynamic>
          >(mixedInstancesPolicy, (value) => value.toMap()),
      'name': ?name,
      'namePrefix': ?namePrefix,
      'placementGroup': ?placementGroup,
      'predictedCapacity': ?predictedCapacity,
      'protectFromScaleIn': ?protectFromScaleIn,
      'region': ?region,
      'serviceLinkedRoleArn': ?serviceLinkedRoleArn,
      'suspendedProcesses': ?suspendedProcesses,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupTag>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) => pulumi.Input.encodeList<GroupTag, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'targetGroupArns': ?targetGroupArns,
      'terminationPolicies': ?terminationPolicies,
      'trafficSources':
          ?pulumi.Input.mapOptionalInputValue<
            List<GroupTrafficSource>,
            List<Map<String, dynamic>>
          >(
            trafficSources,
            (value) =>
                pulumi.Input.encodeList<
                  GroupTrafficSource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcZoneIdentifiers': ?vpcZoneIdentifiers,
      'waitForCapacityTimeout': ?waitForCapacityTimeout,
      'waitForElbCapacity': ?waitForElbCapacity,
      'warmPool':
          ?pulumi.Input.mapOptionalInputValue<
            GroupWarmPool,
            Map<String, dynamic>
          >(warmPool, (value) => value.toMap()),
      'warmPoolSize': ?warmPoolSize,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      availabilityZoneDistribution: pulumi.decodeOptionalObjectInput(
        map['availabilityZoneDistribution'],
        GroupAvailabilityZoneDistribution.fromMap,
      ),
      availabilityZones: pulumi.decodeOptionalInput(
        map['availabilityZones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      capacityRebalance: pulumi.decodeOptionalInput(
        map['capacityRebalance'],
        pulumi.decodeBool,
      ),
      capacityReservationSpecification: pulumi.decodeOptionalObjectInput(
        map['capacityReservationSpecification'],
        GroupCapacityReservationSpecification.fromMap,
      ),
      context: pulumi.decodeOptionalInput(map['context'], pulumi.decodeString),
      defaultCooldown: pulumi.decodeOptionalInput(
        map['defaultCooldown'],
        pulumi.decodeInt,
      ),
      defaultInstanceWarmup: pulumi.decodeOptionalInput(
        map['defaultInstanceWarmup'],
        pulumi.decodeInt,
      ),
      desiredCapacity: pulumi.decodeOptionalInput(
        map['desiredCapacity'],
        pulumi.decodeInt,
      ),
      desiredCapacityType: pulumi.decodeOptionalInput(
        map['desiredCapacityType'],
        pulumi.decodeString,
      ),
      enabledMetrics: pulumi.decodeOptionalInput(
        map['enabledMetrics'],
        (value) => pulumi.decodeEnumList(value, Metric.fromValue),
      ),
      forceDelete: pulumi.decodeOptionalInput(
        map['forceDelete'],
        pulumi.decodeBool,
      ),
      forceDeleteWarmPool: pulumi.decodeOptionalInput(
        map['forceDeleteWarmPool'],
        pulumi.decodeBool,
      ),
      healthCheckGracePeriod: pulumi.decodeOptionalInput(
        map['healthCheckGracePeriod'],
        pulumi.decodeInt,
      ),
      healthCheckType: pulumi.decodeOptionalInput(
        map['healthCheckType'],
        pulumi.decodeString,
      ),
      ignoreFailedScalingActivities: pulumi.decodeOptionalInput(
        map['ignoreFailedScalingActivities'],
        pulumi.decodeBool,
      ),
      initialLifecycleHooks: pulumi.decodeOptionalInput(
        map['initialLifecycleHooks'],
        (value) =>
            pulumi.decodeObjectList(value, GroupInitialLifecycleHook.fromMap),
      ),
      instanceLifecyclePolicy: pulumi.decodeOptionalObjectInput(
        map['instanceLifecyclePolicy'],
        GroupInstanceLifecyclePolicy.fromMap,
      ),
      instanceMaintenancePolicy: pulumi.decodeOptionalObjectInput(
        map['instanceMaintenancePolicy'],
        GroupInstanceMaintenancePolicy.fromMap,
      ),
      instanceRefresh: pulumi.decodeOptionalObjectInput(
        map['instanceRefresh'],
        GroupInstanceRefresh.fromMap,
      ),
      launchConfiguration: pulumi.decodeOptionalInput(
        map['launchConfiguration'],
        (value) => value,
      ),
      launchTemplate: pulumi.decodeOptionalObjectInput(
        map['launchTemplate'],
        GroupLaunchTemplate.fromMap,
      ),
      loadBalancers: pulumi.decodeOptionalInput(
        map['loadBalancers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      maxInstanceLifetime: pulumi.decodeOptionalInput(
        map['maxInstanceLifetime'],
        pulumi.decodeInt,
      ),
      maxSize: pulumi.decodeOptionalInput(map['maxSize'], pulumi.decodeInt),
      metricsGranularity: pulumi.decodeOptionalInput(
        map['metricsGranularity'],
        (value) => value,
      ),
      minElbCapacity: pulumi.decodeOptionalInput(
        map['minElbCapacity'],
        pulumi.decodeInt,
      ),
      minSize: pulumi.decodeOptionalInput(map['minSize'], pulumi.decodeInt),
      mixedInstancesPolicy: pulumi.decodeOptionalObjectInput(
        map['mixedInstancesPolicy'],
        GroupMixedInstancesPolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      placementGroup: pulumi.decodeOptionalInput(
        map['placementGroup'],
        (value) => value,
      ),
      predictedCapacity: pulumi.decodeOptionalInput(
        map['predictedCapacity'],
        pulumi.decodeInt,
      ),
      protectFromScaleIn: pulumi.decodeOptionalInput(
        map['protectFromScaleIn'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceLinkedRoleArn: pulumi.decodeOptionalInput(
        map['serviceLinkedRoleArn'],
        pulumi.decodeString,
      ),
      suspendedProcesses: pulumi.decodeOptionalInput(
        map['suspendedProcesses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, GroupTag.fromMap),
      ),
      targetGroupArns: pulumi.decodeOptionalInput(
        map['targetGroupArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      terminationPolicies: pulumi.decodeOptionalInput(
        map['terminationPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      trafficSources: pulumi.decodeOptionalInput(
        map['trafficSources'],
        (value) => pulumi.decodeObjectList(value, GroupTrafficSource.fromMap),
      ),
      vpcZoneIdentifiers: pulumi.decodeOptionalInput(
        map['vpcZoneIdentifiers'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      waitForCapacityTimeout: pulumi.decodeOptionalInput(
        map['waitForCapacityTimeout'],
        pulumi.decodeString,
      ),
      waitForElbCapacity: pulumi.decodeOptionalInput(
        map['waitForElbCapacity'],
        pulumi.decodeInt,
      ),
      warmPool: pulumi.decodeOptionalObjectInput(
        map['warmPool'],
        GroupWarmPool.fromMap,
      ),
      warmPoolSize: pulumi.decodeOptionalInput(
        map['warmPoolSize'],
        pulumi.decodeInt,
      ),
    );
  }
}
