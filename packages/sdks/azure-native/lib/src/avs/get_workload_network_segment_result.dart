// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';
import 'workload_network_segment_port_vif_response.dart';
import 'workload_network_segment_subnet_response.dart';

/// Result data returned by getWorkloadNetworkSegment.
class const GetWorkloadNetworkSegmentResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gateway which to connect segment to.
  final String? connectedGateway,

  /// Display name of the segment.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Port Vif which segment is associated with.
  final List<WorkloadNetworkSegmentPortVifResponse>? portVif,

  /// The provisioning state
  final String? provisioningState,

  /// NSX revision number.
  final double? revision,

  /// Segment status.
  final String? status,

  /// Subnet which to connect segment to.
  final WorkloadNetworkSegmentSubnetResponse? subnet,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectedGateway': ?connectedGateway,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'portVif': ?switch (portVif) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            WorkloadNetworkSegmentPortVifResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'revision': ?revision,
      'status': ?status,
      'subnet': ?subnet?.toMap(),
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectedGateway: pulumi.decodeOptional(
        map['connectedGateway'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      portVif: pulumi.decodeOptional(
        map['portVif'],
        (value) => pulumi.decodeObjectList(
          value,
          WorkloadNetworkSegmentPortVifResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeNumber),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      subnet: pulumi.decodeNullableObject(
        map['subnet'],
        WorkloadNetworkSegmentSubnetResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
