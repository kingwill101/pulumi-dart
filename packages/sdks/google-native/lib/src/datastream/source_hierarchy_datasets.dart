// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_template.dart';

/// Destination datasets are created so that hierarchy of the destination data objects matches the source hierarchy.
class const SourceHierarchyDatasets({
  /// The dataset template to use for dynamic dataset creation.
  final pulumi.Input<DatasetTemplate?>? datasetTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetTemplate':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetTemplate,
            Map<String, dynamic>
          >(datasetTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetTemplate: pulumi.decodeOptionalObjectInput(
        map['datasetTemplate'],
        DatasetTemplate.fromMap,
      ),
    );
  }
}
