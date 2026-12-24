// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_template_response.dart';

/// Destination datasets are created so that hierarchy of the destination data objects matches the source hierarchy.
class const SourceHierarchyDatasetsResponse({
  /// The dataset template to use for dynamic dataset creation.
  required final pulumi.Input<DatasetTemplateResponse> datasetTemplate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasetTemplate':
          pulumi.Input.mapInputValue<
            DatasetTemplateResponse,
            Map<String, dynamic>
          >(datasetTemplate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasetTemplate: pulumi.decodeObjectInput(
        map['datasetTemplate'],
        DatasetTemplateResponse.fromMap,
      ),
    );
  }
}
