// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'system_data_response.dart';

/// Result data returned by getWorkloadNetworkPortMirroring.
class const GetWorkloadNetworkPortMirroringResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Destination VM Group.
  final String? destination,

  /// Direction of port mirroring profile.
  final String? direction,

  /// Display name of the port mirroring profile.
  final String? displayName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// The provisioning state
  final String? provisioningState,

  /// NSX revision number.
  final double? revision,

  /// Source VM Group.
  final String? source,

  /// Port Mirroring Status.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'destination': ?destination,
      'direction': ?direction,
      'displayName': ?displayName,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'revision': ?revision,
      'source': ?source,
      'status': ?status,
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
      destination: pulumi.decodeOptional(
        map['destination'],
        pulumi.decodeString,
      ),
      direction: pulumi.decodeOptional(map['direction'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      revision: pulumi.decodeOptional(map['revision'], pulumi.decodeNumber),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
