// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dedicated_host_available_capacity.dart';
import 'get_dedicated_host_filter.dart';
import 'get_dedicated_host_instance.dart';

/// Result data returned by getDedicatedHost.
class const GetDedicatedHostResult({
  /// Time that the Dedicated Host was allocated, in RFC3339 format.
  final String? allocationTime,

  /// Whether the Dedicated Host supports multiple instance types of the same instance family. Valid values: `on`, `off`.
  final String? allowsMultipleInstanceTypes,

  /// ARN of the Dedicated Host.
  final String? arn,

  /// The ID of the Outpost hardware asset on which the Dedicated Host is allocated.
  final String? assetId,

  /// Whether auto-placement is on or off.
  final String? autoPlacement,

  /// Availability Zone of the Dedicated Host.
  final String? availabilityZone,

  /// AZ ID of the Availability Zone in which the Dedicated Host is allocated (e.g., `use1-az1`).
  final String? availabilityZoneId,

  /// The number of instances that can be launched onto the Dedicated Host based on the host's available capacity.
  final List<GetDedicatedHostAvailableCapacity>? availableCapacities,

  /// Number of cores on the Dedicated Host.
  final int? cores,
  final List<GetDedicatedHostFilter>? filters,
  final String? hostId,

  /// Whether host maintenance is enabled or disabled for the Dedicated Host. Valid values: `on`, `off`.
  final String? hostMaintenance,

  /// Whether host recovery is enabled or disabled for the Dedicated Host.
  final String? hostRecovery,

  /// The reservation ID of the Dedicated Host.
  final String? hostReservationId,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// Instance family supported by the Dedicated Host. For example, "m5".
  final String? instanceFamily,

  /// The instance type of the running instance.
  final String? instanceType,

  /// The instances running on the Dedicated Host. See `instances` below.
  final List<GetDedicatedHostInstance>? instances,

  /// Whether the Dedicated Host is in a host resource group.
  final bool? memberOfServiceLinkedResourceGroup,

  /// ARN of the AWS Outpost on which the Dedicated Host is allocated.
  final String? outpostArn,

  /// The ID of the AWS account that owns the instance.
  final String? ownerId,
  final String? region,

  /// Time that the Dedicated Host was released, in RFC3339 format.
  final String? releaseTime,

  /// Number of sockets on the Dedicated Host.
  final int? sockets,

  /// Allocation state of the Dedicated Host. Valid values: `available`, `under-assessment`, `permanent-failure`, `released`, `released-permanent-failure`, `pending`.
  final String? state,
  final Map<String, String>? tags,

  /// Total number of vCPUs on the Dedicated Host.
  final int? totalVcpus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocationTime': ?allocationTime,
      'allowsMultipleInstanceTypes': ?allowsMultipleInstanceTypes,
      'arn': ?arn,
      'assetId': ?assetId,
      'autoPlacement': ?autoPlacement,
      'availabilityZone': ?availabilityZone,
      'availabilityZoneId': ?availabilityZoneId,
      'availableCapacities': ?switch (availableCapacities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedHostAvailableCapacity,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cores': ?cores,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDedicatedHostFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'hostId': ?hostId,
      'hostMaintenance': ?hostMaintenance,
      'hostRecovery': ?hostRecovery,
      'hostReservationId': ?hostReservationId,
      'id': ?id,
      'instanceFamily': ?instanceFamily,
      'instanceType': ?instanceType,
      'instances': ?switch (instances) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDedicatedHostInstance,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'memberOfServiceLinkedResourceGroup': ?memberOfServiceLinkedResourceGroup,
      'outpostArn': ?outpostArn,
      'ownerId': ?ownerId,
      'region': ?region,
      'releaseTime': ?releaseTime,
      'sockets': ?sockets,
      'state': ?state,
      'tags': ?tags,
      'totalVcpus': ?totalVcpus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocationTime: pulumi.decodeOptional(
        map['allocationTime'],
        pulumi.decodeString,
      ),
      allowsMultipleInstanceTypes: pulumi.decodeOptional(
        map['allowsMultipleInstanceTypes'],
        pulumi.decodeString,
      ),
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      assetId: pulumi.decodeOptional(map['assetId'], pulumi.decodeString),
      autoPlacement: pulumi.decodeOptional(
        map['autoPlacement'],
        pulumi.decodeString,
      ),
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      availabilityZoneId: pulumi.decodeOptional(
        map['availabilityZoneId'],
        pulumi.decodeString,
      ),
      availableCapacities: pulumi.decodeOptional(
        map['availableCapacities'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDedicatedHostAvailableCapacity.fromMap,
        ),
      ),
      cores: pulumi.decodeOptional(map['cores'], pulumi.decodeInt),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetDedicatedHostFilter.fromMap),
      ),
      hostId: pulumi.decodeOptional(map['hostId'], pulumi.decodeString),
      hostMaintenance: pulumi.decodeOptional(
        map['hostMaintenance'],
        pulumi.decodeString,
      ),
      hostRecovery: pulumi.decodeOptional(
        map['hostRecovery'],
        pulumi.decodeString,
      ),
      hostReservationId: pulumi.decodeOptional(
        map['hostReservationId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceFamily: pulumi.decodeOptional(
        map['instanceFamily'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      instances: pulumi.decodeOptional(
        map['instances'],
        (value) =>
            pulumi.decodeObjectList(value, GetDedicatedHostInstance.fromMap),
      ),
      memberOfServiceLinkedResourceGroup: pulumi.decodeOptional(
        map['memberOfServiceLinkedResourceGroup'],
        pulumi.decodeBool,
      ),
      outpostArn: pulumi.decodeOptional(map['outpostArn'], pulumi.decodeString),
      ownerId: pulumi.decodeOptional(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      releaseTime: pulumi.decodeOptional(
        map['releaseTime'],
        pulumi.decodeString,
      ),
      sockets: pulumi.decodeOptional(map['sockets'], pulumi.decodeInt),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      totalVcpus: pulumi.decodeOptional(map['totalVcpus'], pulumi.decodeInt),
    );
  }
}
