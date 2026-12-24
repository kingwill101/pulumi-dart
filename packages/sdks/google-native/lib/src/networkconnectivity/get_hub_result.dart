// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'routing_vpcresponse.dart';
import 'spoke_summary_response.dart';

/// Result data returned by getHub.
class const GetHubResult({
  /// The time the hub was created.
  final String? createTime,

  /// An optional description of the hub.
  final String? description,

  /// Optional labels in key-value pair format. For more information about labels, see [Requirements for labels](https://cloud.google.com/resource-manager/docs/creating-managing-labels#requirements).
  final Map<String, String>? labels,

  /// Immutable. The name of the hub. Hub names must be unique. They use the following form: `projects/{project_number}/locations/global/hubs/{hub_id}`
  final String? name,

  /// The route tables that belong to this hub. They use the following form: `projects/{project_number}/locations/global/hubs/{hub_id}/routeTables/{route_table_id}` This field is read-only. Network Connectivity Center automatically populates it based on the route tables nested under the hub.
  final List<String>? routeTables,

  /// The VPC networks associated with this hub's spokes. This field is read-only. Network Connectivity Center automatically populates it based on the set of spokes attached to the hub.
  final List<RoutingVPCResponse>? routingVpcs,

  /// A summary of the spokes associated with a hub. The summary includes a count of spokes according to type and according to state. If any spokes are inactive, the summary also lists the reasons they are inactive, including a count for each reason.
  final SpokeSummaryResponse? spokeSummary,

  /// The current lifecycle state of this hub.
  final String? state,

  /// The Google-generated UUID for the hub. This value is unique across all hub resources. If a hub is deleted and another with the same name is created, the new hub is assigned a different unique_id.
  final String? uniqueId,

  /// The time the hub was last updated.
  final String? updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': ?createTime,
      'description': ?description,
      'labels': ?labels,
      'name': ?name,
      'routeTables': ?routeTables,
      'routingVpcs': ?switch (routingVpcs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<RoutingVPCResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'spokeSummary': ?spokeSummary?.toMap(),
      'state': ?state,
      'uniqueId': ?uniqueId,
      'updateTime': ?updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      routeTables: pulumi.decodeOptional(
        map['routeTables'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      routingVpcs: pulumi.decodeOptional(
        map['routingVpcs'],
        (value) => pulumi.decodeObjectList(value, RoutingVPCResponse.fromMap),
      ),
      spokeSummary: pulumi.decodeNullableObject(
        map['spokeSummary'],
        SpokeSummaryResponse.fromMap,
      ),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      uniqueId: pulumi.decodeOptional(map['uniqueId'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
    );
  }
}
