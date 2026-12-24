// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'listing_bigquery_dataset_effective_replica.dart';
import 'listing_bigquery_dataset_selected_resource.dart';

class const ListingBigqueryDataset({
  /// Resource name of the dataset source for this listing. e.g. projects/myproject/datasets/123
  required final pulumi.Input<String> dataset,

  /// (Output)
  /// Server owned effective state of replicas. Contains both primary and secondary replicas.
  /// Each replica includes a system-computed (output-only) state and primary designation.
  /// Structure is documented below.
  final pulumi.Input<List<ListingBigqueryDatasetEffectiveReplica>?>?
  effectiveReplicas,

  /// A list of regions where the publisher has created shared dataset replicas.
  final pulumi.Input<List<String>?>? replicaLocations,

  /// Resource in this dataset that is selectively shared. This field is required for data clean room exchanges.
  /// Structure is documented below.
  final pulumi.Input<List<ListingBigqueryDatasetSelectedResource>?>?
  selectedResources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset': dataset,
      'effectiveReplicas':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingBigqueryDatasetEffectiveReplica>,
            List<Map<String, dynamic>>
          >(
            effectiveReplicas,
            (value) =>
                pulumi.Input.encodeList<
                  ListingBigqueryDatasetEffectiveReplica,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'replicaLocations': ?replicaLocations,
      'selectedResources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ListingBigqueryDatasetSelectedResource>,
            List<Map<String, dynamic>>
          >(
            selectedResources,
            (value) =>
                pulumi.Input.encodeList<
                  ListingBigqueryDatasetSelectedResource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeInput(map['dataset'], pulumi.decodeString),
      effectiveReplicas: pulumi.decodeOptionalInput(
        map['effectiveReplicas'],
        (value) => pulumi.decodeObjectList(
          value,
          ListingBigqueryDatasetEffectiveReplica.fromMap,
        ),
      ),
      replicaLocations: pulumi.decodeOptionalInput(
        map['replicaLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      selectedResources: pulumi.decodeOptionalInput(
        map['selectedResources'],
        (value) => pulumi.decodeObjectList(
          value,
          ListingBigqueryDatasetSelectedResource.fromMap,
        ),
      ),
    );
  }
}
