// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'partition_type_status_patch.dart';
import 'shareable_summary_status_patch.dart';

/// PoolStatus contains status information for a single resource pool.
class const PoolStatusPatch({
  /// AllocatedDevices is the number of devices currently allocated to claims. A value of 0 means no devices are allocated. May be unset when validationError is set.
  final pulumi.Input<int?>? allocatedDevices,

  /// AvailableDevices is the number of devices available for allocation. This equals TotalDevices - AllocatedDevices - UnavailableDevices. A value of 0 means no devices are currently available. May be unset when validationError is set.
  final pulumi.Input<int?>? availableDevices,

  /// Driver is the DRA driver name for this pool. Must be a DNS subdomain (e.g., "gpu.example.com").
  final pulumi.Input<String?>? driver,

  /// Generation is the pool generation observed across all ResourceSlices in this pool. Only the latest generation is reported. During a generation rollout, if not all slices at the latest generation have been published, the pool is included with a validationError and device counts unset.
  final pulumi.Input<int?>? generation,

  /// NodeName is the node this pool is associated with. When omitted, the pool is not associated with a specific node. Must be a valid DNS subdomain name (RFC1123).
  final pulumi.Input<String?>? nodeName,

  /// PartitionSummary reports allocatability per (attribute, partition type) for a partitionable pool that publishes SharedCounters. Each entry names the grouping attribute it was resolved from: the PartitionTypeAttribute declared by a device's own slice, or for devices whose slice declares none, the default named in the request. A pool that mixes partitions declared under different attributes reports each independently. When no slice declares an attribute and the request names no default, the pool reports no partition summary.
  final pulumi.Input<List<PartitionTypeStatusPatch>?>? partitionSummary,

  /// PoolName is the name of the pool. Must be a valid resource pool name (DNS subdomains separated by "/").
  final pulumi.Input<String?>? poolName,

  /// ResourceSliceCount is the number of ResourceSlices that make up this pool. May be unset when validationError is set.
  final pulumi.Input<int?>? resourceSliceCount,

  /// ShareableSummary reports aggregate capacity for a pool that contains devices with AllowMultipleAllocations. It is populated only when at least one device in the pool is shareable.
  final pulumi.Input<ShareableSummaryStatusPatch?>? shareableSummary,

  /// TotalDevices is the total number of devices in the pool across all slices. A value of 0 means the pool has no devices. May be unset when validationError is set.
  final pulumi.Input<int?>? totalDevices,

  /// UnavailableDevices is the number of devices that are not available due to taints or other conditions, but are not allocated. A value of 0 means all unallocated devices are available. May be unset when validationError is set.
  final pulumi.Input<int?>? unavailableDevices,

  /// ValidationError is set when the pool's data could not be fully validated (e.g., incomplete slice publication). When set, device count fields and ResourceSliceCount may be unset.
  final pulumi.Input<String?>? validationError,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allocatedDevices': ?allocatedDevices,
      'availableDevices': ?availableDevices,
      'driver': ?driver,
      'generation': ?generation,
      'nodeName': ?nodeName,
      'partitionSummary':
          ?pulumi.Input.mapOptionalInputValue<
            List<PartitionTypeStatusPatch>,
            List<Map<String, dynamic>>
          >(
            partitionSummary,
            (value) =>
                pulumi.Input.encodeList<
                  PartitionTypeStatusPatch,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'poolName': ?poolName,
      'resourceSliceCount': ?resourceSliceCount,
      'shareableSummary':
          ?pulumi.Input.mapOptionalInputValue<
            ShareableSummaryStatusPatch,
            Map<String, dynamic>
          >(shareableSummary, (value) => value.toMap()),
      'totalDevices': ?totalDevices,
      'unavailableDevices': ?unavailableDevices,
      'validationError': ?validationError,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allocatedDevices: pulumi.decodeOptionalInput(
        map['allocatedDevices'],
        pulumi.decodeInt,
      ),
      availableDevices: pulumi.decodeOptionalInput(
        map['availableDevices'],
        pulumi.decodeInt,
      ),
      driver: pulumi.decodeOptionalInput(map['driver'], pulumi.decodeString),
      generation: pulumi.decodeOptionalInput(
        map['generation'],
        pulumi.decodeInt,
      ),
      nodeName: pulumi.decodeOptionalInput(
        map['nodeName'],
        pulumi.decodeString,
      ),
      partitionSummary: pulumi.decodeOptionalInput(
        map['partitionSummary'],
        (value) =>
            pulumi.decodeObjectList(value, PartitionTypeStatusPatch.fromMap),
      ),
      poolName: pulumi.decodeOptionalInput(
        map['poolName'],
        pulumi.decodeString,
      ),
      resourceSliceCount: pulumi.decodeOptionalInput(
        map['resourceSliceCount'],
        pulumi.decodeInt,
      ),
      shareableSummary: pulumi.decodeOptionalObjectInput(
        map['shareableSummary'],
        ShareableSummaryStatusPatch.fromMap,
      ),
      totalDevices: pulumi.decodeOptionalInput(
        map['totalDevices'],
        pulumi.decodeInt,
      ),
      unavailableDevices: pulumi.decodeOptionalInput(
        map['unavailableDevices'],
        pulumi.decodeInt,
      ),
      validationError: pulumi.decodeOptionalInput(
        map['validationError'],
        pulumi.decodeString,
      ),
    );
  }
}
