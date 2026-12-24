// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'single_target_dataset.dart';
import 'source_hierarchy_datasets.dart';

/// BigQuery destination configuration
class const BigQueryDestinationConfig({
  /// The guaranteed data freshness (in seconds) when querying tables created by the stream. Editing this field will only affect new tables created in the future, but existing tables will not be impacted. Lower values mean that queries will return fresher data, but may result in higher cost.
  final pulumi.Input<String?>? dataFreshness,

  /// Single destination dataset.
  final pulumi.Input<SingleTargetDataset?>? singleTargetDataset,

  /// Source hierarchy datasets.
  final pulumi.Input<SourceHierarchyDatasets?>? sourceHierarchyDatasets,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataFreshness': ?dataFreshness,
      'singleTargetDataset':
          ?pulumi.Input.mapOptionalInputValue<
            SingleTargetDataset,
            Map<String, dynamic>
          >(singleTargetDataset, (value) => value.toMap()),
      'sourceHierarchyDatasets':
          ?pulumi.Input.mapOptionalInputValue<
            SourceHierarchyDatasets,
            Map<String, dynamic>
          >(sourceHierarchyDatasets, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataFreshness: pulumi.decodeOptionalInput(
        map['dataFreshness'],
        pulumi.decodeString,
      ),
      singleTargetDataset: pulumi.decodeOptionalObjectInput(
        map['singleTargetDataset'],
        SingleTargetDataset.fromMap,
      ),
      sourceHierarchyDatasets: pulumi.decodeOptionalObjectInput(
        map['sourceHierarchyDatasets'],
        SourceHierarchyDatasets.fromMap,
      ),
    );
  }
}
