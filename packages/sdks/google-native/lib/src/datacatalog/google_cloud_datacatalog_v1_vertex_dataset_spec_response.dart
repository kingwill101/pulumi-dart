// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Specification for vertex dataset resources.
class const GoogleCloudDatacatalogV1VertexDatasetSpecResponse({
  /// The number of DataItems in this Dataset. Only apply for non-structured Dataset.
  required final pulumi.Input<String> dataItemCount,

  /// Type of the dataset.
  required final pulumi.Input<String> dataType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataItemCount': dataItemCount,
      'dataType': dataType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataItemCount: pulumi.decodeInput(
        map['dataItemCount'],
        pulumi.decodeString,
      ),
      dataType: pulumi.decodeInput(map['dataType'], pulumi.decodeString),
    );
  }
}
