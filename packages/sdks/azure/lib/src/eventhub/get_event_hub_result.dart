// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getEventHub.
class const GetEventHubResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final String? namespaceName,

  /// The number of partitions in the EventHub.
  final int? partitionCount,

  /// The identifiers for the partitions of this EventHub.
  final List<String>? partitionIds,
  final String? resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'namespaceName': ?namespaceName,
      'partitionCount': ?partitionCount,
      'partitionIds': ?partitionIds,
      'resourceGroupName': ?resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      namespaceName: pulumi.decodeOptional(
        map['namespaceName'],
        pulumi.decodeString,
      ),
      partitionCount: pulumi.decodeOptional(
        map['partitionCount'],
        pulumi.decodeInt,
      ),
      partitionIds: pulumi.decodeOptional(
        map['partitionIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
