// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'single_target_dataset_response.dart';
import 'source_hierarchy_datasets_response.dart';

/// BigQuery destination configuration
class const BigQueryDestinationConfigResponse({
  /// The guaranteed data freshness (in seconds) when querying tables created by the stream. Editing this field will only affect new tables created in the future, but existing tables will not be impacted. Lower values mean that queries will return fresher data, but may result in higher cost.
  required final pulumi.Input<String> dataFreshness,

  /// Single destination dataset.
  required final pulumi.Input<SingleTargetDatasetResponse> singleTargetDataset,

  /// Source hierarchy datasets.
  required final pulumi.Input<SourceHierarchyDatasetsResponse>
  sourceHierarchyDatasets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFreshness': dataFreshness,
      'singleTargetDataset':
          pulumi.Input.mapInputValue<
            SingleTargetDatasetResponse,
            Map<String, dynamic>
          >(singleTargetDataset, (value) => value.toMap()),
      'sourceHierarchyDatasets':
          pulumi.Input.mapInputValue<
            SourceHierarchyDatasetsResponse,
            Map<String, dynamic>
          >(sourceHierarchyDatasets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFreshness: pulumi.decodeInput(
        map['dataFreshness'],
        pulumi.decodeString,
      ),
      singleTargetDataset: pulumi.decodeObjectInput(
        map['singleTargetDataset'],
        SingleTargetDatasetResponse.fromMap,
      ),
      sourceHierarchyDatasets: pulumi.decodeObjectInput(
        map['sourceHierarchyDatasets'],
        SourceHierarchyDatasetsResponse.fromMap,
      ),
    );
  }
}
