// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_datacatalog_v1_vertex_dataset_spec_data_type.dart';

/// Specification for vertex dataset resources.
class const GoogleCloudDatacatalogV1VertexDatasetSpec({
  /// The number of DataItems in this Dataset. Only apply for non-structured Dataset.
  final pulumi.Input<String?>? dataItemCount,

  /// Type of the dataset.
  final pulumi.Input<GoogleCloudDatacatalogV1VertexDatasetSpecDataType?>?
  dataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataItemCount': ?dataItemCount,
      'dataType':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDatacatalogV1VertexDatasetSpecDataType,
            String
          >(dataType, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataItemCount: pulumi.decodeOptionalInput(
        map['dataItemCount'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeEnumOptionalInput(
        map['dataType'],
        GoogleCloudDatacatalogV1VertexDatasetSpecDataType.fromValue,
      ),
    );
  }
}
