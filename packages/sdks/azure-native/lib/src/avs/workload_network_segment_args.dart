// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'workload_network_segment_subnet.dart';

/// {@template pulumi_avs_workload_network_segment_args_doc}
/// The set of arguments for WorkloadNetworkSegment.
/// {@endtemplate}
/// {@macro pulumi_avs_workload_network_segment_args_doc}
class const WorkloadNetworkSegmentArgs({
  /// Gateway which to connect segment to.
  final pulumi.Input<String?>? connectedGateway,

  /// Display name of the segment.
  final pulumi.Input<String?>? displayName,

  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// NSX revision number.
  final pulumi.Input<double?>? revision,

  /// The ID of the NSX Segment
  final pulumi.Input<String?>? segmentId,

  /// Subnet which to connect segment to.
  final pulumi.Input<WorkloadNetworkSegmentSubnet?>? subnet,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectedGateway': ?connectedGateway,
      'displayName': ?displayName,
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'revision': ?revision,
      'segmentId': ?segmentId,
      'subnet':
          ?pulumi.Input.mapOptionalInputValue<
            WorkloadNetworkSegmentSubnet,
            Map<String, dynamic>
          >(subnet, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectedGateway: pulumi.decodeOptionalInput(
        map['connectedGateway'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptionalInput(
        map['revision'],
        pulumi.decodeNumber,
      ),
      segmentId: pulumi.decodeOptionalInput(
        map['segmentId'],
        pulumi.decodeString,
      ),
      subnet: pulumi.decodeOptionalObjectInput(
        map['subnet'],
        WorkloadNetworkSegmentSubnet.fromMap,
      ),
    );
  }
}
