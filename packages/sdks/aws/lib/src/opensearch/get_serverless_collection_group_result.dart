// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_collection_group_capacity_limit.dart';

/// Result data returned by getServerlessCollectionGroup.
class const GetServerlessCollectionGroupResult({
  /// ARN of the collection group.
  final String? arn,

  /// Capacity limits configured for the collection group. See `capacityLimits` below for details.
  final List<GetServerlessCollectionGroupCapacityLimit>? capacityLimits,

  /// Date the collection group was created.
  final String? createdDate,

  /// Description of the collection group.
  final String? description,

  /// Generation of Amazon OpenSearch Serverless for the collection group.
  final String? generation,
  final String? id,
  final String? name,
  final String? region,

  /// Whether standby replicas should be used for collections in this group.
  final String? standbyReplicas,

  /// Map of tags assigned to the collection group.
  final Map<String, String>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'capacityLimits': ?switch (capacityLimits) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetServerlessCollectionGroupCapacityLimit,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdDate': ?createdDate,
      'description': ?description,
      'generation': ?generation,
      'id': ?id,
      'name': ?name,
      'region': ?region,
      'standbyReplicas': ?standbyReplicas,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptional(map['arn'], pulumi.decodeString),
      capacityLimits: pulumi.decodeOptional(
        map['capacityLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessCollectionGroupCapacityLimit.fromMap,
        ),
      ),
      createdDate: pulumi.decodeOptional(
        map['createdDate'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      generation: pulumi.decodeOptional(map['generation'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      standbyReplicas: pulumi.decodeOptional(
        map['standbyReplicas'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
