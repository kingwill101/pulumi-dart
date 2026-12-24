// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_avs_get_workload_network_segment_args_doc}
/// Arguments for getWorkloadNetworkSegment.
/// {@endtemplate}
/// {@macro pulumi_avs_get_workload_network_segment_args_doc}
class const GetWorkloadNetworkSegmentArgs({
  /// Name of the private cloud
  required final pulumi.Input<String> privateCloudName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The ID of the NSX Segment
  required final pulumi.Input<String> segmentId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateCloudName': privateCloudName,
      'resourceGroupName': resourceGroupName,
      'segmentId': segmentId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateCloudName: pulumi.decodeInput(
        map['privateCloudName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      segmentId: pulumi.decodeInput(map['segmentId'], pulumi.decodeString),
    );
  }
}
