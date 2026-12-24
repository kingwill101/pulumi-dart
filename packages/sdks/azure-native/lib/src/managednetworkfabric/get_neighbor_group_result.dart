// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'neighbor_group_destination_response.dart';
import 'system_data_response.dart';

/// Result data returned by getNeighborGroup.
class const GetNeighborGroupResult({
  /// Switch configuration description.
  final String? annotation,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// An array of destination IPv4 Addresses or IPv6 Addresses.
  final NeighborGroupDestinationResponse? destination,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// List of NetworkTap IDs where neighbor group is associated.
  final List<String>? networkTapIds,

  /// List of Network Tap Rule IDs where neighbor group is associated.
  final List<String>? networkTapRuleIds,

  /// The provisioning state of the resource.
  final String? provisioningState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotation': ?annotation,
      'azureApiVersion': ?azureApiVersion,
      'destination': ?destination?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'networkTapIds': ?networkTapIds,
      'networkTapRuleIds': ?networkTapRuleIds,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotation: pulumi.decodeOptional(map['annotation'], pulumi.decodeString),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      destination: pulumi.decodeNullableObject(
        map['destination'],
        NeighborGroupDestinationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      networkTapIds: pulumi.decodeOptional(
        map['networkTapIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      networkTapRuleIds: pulumi.decodeOptional(
        map['networkTapRuleIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
