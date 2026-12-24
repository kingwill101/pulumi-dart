// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_reference_response.dart';

class const DatasetAccessEntryResponse({
  /// [Required] The dataset this entry applies to.
  required final pulumi.Input<DatasetReferenceResponse> dataset,
  required final pulumi.Input<List<String>> targetTypes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<
            DatasetReferenceResponse,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'targetTypes': targetTypes,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReferenceResponse.fromMap,
      ),
      targetTypes: pulumi.decodeInput(
        map['targetTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
