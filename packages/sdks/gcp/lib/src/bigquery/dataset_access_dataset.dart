// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_access_dataset_dataset.dart';

class const DatasetAccessDataset({
  /// The dataset this entry applies to
  /// Structure is documented below.
  required final pulumi.Input<DatasetAccessDatasetDataset> dataset,

  /// Which resources in the dataset this entry applies to. Currently, only views are supported,
  /// but additional target types may be added in the future. Possible values: VIEWS
  required final pulumi.Input<List<String>> targetTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            DatasetAccessDatasetDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'targetTypes': targetTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetAccessDatasetDataset.fromMap,
      ),
      targetTypes: pulumi.decodeInput(
        map['targetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
