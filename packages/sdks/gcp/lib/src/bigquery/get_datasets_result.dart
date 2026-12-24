// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_datasets_dataset.dart';

/// Result data returned by getDatasets.
class const GetDatasetsResult({
  /// A list of all retrieved BigQuery datasets. Structure is defined below.
  final List<GetDatasetsDataset>? datasets,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets': ?switch (datasets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetDatasetsDataset, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeOptional(
        map['datasets'],
        (value) => pulumi.decodeObjectList(value, GetDatasetsDataset.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
    );
  }
}
