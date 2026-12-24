// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'stream_destination_config_bigquery_destination_config_source_hierarchy_datasets_dataset_template.dart';

class const StreamDestinationConfigBigqueryDestinationConfigSourceHierarchyDatasets({
  /// Dataset template used for dynamic dataset creation.
  /// Structure is documented below.
  required final pulumi.Input<
    StreamDestinationConfigBigqueryDestinationConfigSourceHierarchyDatasetsDatasetTemplate
  >
  datasetTemplate,

  /// Optional. The project id of the BigQuery dataset. If not specified, the project will be inferred from the stream resource.
  final pulumi.Input<String?>? projectId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetTemplate':
          pulumi.Input.mapInputValue<
            StreamDestinationConfigBigqueryDestinationConfigSourceHierarchyDatasetsDatasetTemplate,
            Map<String, dynamic>
          >(datasetTemplate, (value) => value.toMap()),
      'projectId': ?projectId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetTemplate: pulumi.decodeObjectInput(
        map['datasetTemplate'],
        StreamDestinationConfigBigqueryDestinationConfigSourceHierarchyDatasetsDatasetTemplate
            .fromMap,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
    );
  }
}
