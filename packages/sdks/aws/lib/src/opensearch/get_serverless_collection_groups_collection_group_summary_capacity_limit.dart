// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServerlessCollectionGroupsCollectionGroupSummaryCapacityLimit({
  /// Maximum indexing capacity, in OpenSearch Compute Units (OCUs), for the collection group.
  required final pulumi.Input<double> maxIndexingCapacityInOcu,

  /// Maximum search capacity, in OpenSearch Compute Units (OCUs), for the collection group.
  required final pulumi.Input<double> maxSearchCapacityInOcu,

  /// Minimum indexing capacity, in OpenSearch Compute Units (OCUs), for the collection group.
  required final pulumi.Input<double> minIndexingCapacityInOcu,

  /// Minimum search capacity, in OpenSearch Compute Units (OCUs), for the collection group.
  required final pulumi.Input<double> minSearchCapacityInOcu,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxIndexingCapacityInOcu': maxIndexingCapacityInOcu,
      'maxSearchCapacityInOcu': maxSearchCapacityInOcu,
      'minIndexingCapacityInOcu': minIndexingCapacityInOcu,
      'minSearchCapacityInOcu': minSearchCapacityInOcu,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxIndexingCapacityInOcu: pulumi.decodeInput(
        map['maxIndexingCapacityInOcu'],
        pulumi.decodeNumber,
      ),
      maxSearchCapacityInOcu: pulumi.decodeInput(
        map['maxSearchCapacityInOcu'],
        pulumi.decodeNumber,
      ),
      minIndexingCapacityInOcu: pulumi.decodeInput(
        map['minIndexingCapacityInOcu'],
        pulumi.decodeNumber,
      ),
      minSearchCapacityInOcu: pulumi.decodeInput(
        map['minSearchCapacityInOcu'],
        pulumi.decodeNumber,
      ),
    );
  }
}
