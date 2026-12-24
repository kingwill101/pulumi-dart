// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_dataset_access_dataset_dataset.dart';

class const GetDatasetAccessDataset({
  /// The dataset this entry applies to
  required final pulumi.Input<List<GetDatasetAccessDatasetDataset>> datasets,

  /// Which resources in the dataset this entry applies to. Currently, only views are supported,
  /// but additional target types may be added in the future. Possible values: VIEWS
  required final pulumi.Input<List<String>> targetTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          pulumi.Input.mapInputValue<
            List<GetDatasetAccessDatasetDataset>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  GetDatasetAccessDatasetDataset,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'targetTypes': targetTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDatasetAccessDatasetDataset.fromMap,
        ),
      ),
      targetTypes: pulumi.decodeInput(
        map['targetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
