// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_serverless_collection_groups_collection_group_summary_capacity_limit.dart';

class const GetServerlessCollectionGroupsCollectionGroupSummary({
  /// ARN of the collection group.
  required final pulumi.Input<String> arn,

  /// Capacity limits configured for the collection group. See `capacityLimits` below for details.
  required final pulumi.Input<
    List<GetServerlessCollectionGroupsCollectionGroupSummaryCapacityLimit>
  >
  capacityLimits,

  /// Epoch time, in milliseconds, when the collection group was created.
  required final pulumi.Input<String> createdDate,

  /// Unique identifier for the collection group.
  required final pulumi.Input<String> id,

  /// Name of the collection group.
  required final pulumi.Input<String> name,

  /// Number of collections currently associated with the collection group.
  required final pulumi.Input<int> numberOfCollections,

  /// Whether standby replicas are used for collections in the group.
  required final pulumi.Input<String> standbyReplicas,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': arn,
      'capacityLimits':
          pulumi.Input.mapInputValue<
            List<
              GetServerlessCollectionGroupsCollectionGroupSummaryCapacityLimit
            >,
            List<Map<String, dynamic>>
          >(
            capacityLimits,
            (value) =>
                pulumi.Input.encodeList<
                  GetServerlessCollectionGroupsCollectionGroupSummaryCapacityLimit,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdDate': createdDate,
      'id': id,
      'name': name,
      'numberOfCollections': numberOfCollections,
      'standbyReplicas': standbyReplicas,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeInput(map['arn'], pulumi.decodeString),
      capacityLimits: pulumi.decodeInput(
        map['capacityLimits'],
        (value) => pulumi.decodeObjectList(
          value,
          GetServerlessCollectionGroupsCollectionGroupSummaryCapacityLimit
              .fromMap,
        ),
      ),
      createdDate: pulumi.decodeInput(map['createdDate'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numberOfCollections: pulumi.decodeInput(
        map['numberOfCollections'],
        pulumi.decodeInt,
      ),
      standbyReplicas: pulumi.decodeInput(
        map['standbyReplicas'],
        pulumi.decodeString,
      ),
    );
  }
}
