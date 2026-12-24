// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'display_data_response.dart';

/// Description of the type, names/ids, and input/outputs for a transform.
class const TransformSummaryResponse({
  /// Transform-specific display data.
  required final pulumi.Input<List<DisplayDataResponse>> displayData,

  /// User names for all collection inputs to this transform.
  required final pulumi.Input<List<String>> inputCollectionName,

  /// Type of transform.
  required final pulumi.Input<String> kind,

  /// User provided name for this transform instance.
  required final pulumi.Input<String> name,

  /// User names for all collection outputs to this transform.
  required final pulumi.Input<List<String>> outputCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayData':
          pulumi.Input.mapInputValue<
            List<DisplayDataResponse>,
            List<Map<String, dynamic>>
          >(
            displayData,
            (value) =>
                pulumi.Input.encodeList<
                  DisplayDataResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'inputCollectionName': inputCollectionName,
      'kind': kind,
      'name': name,
      'outputCollectionName': outputCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayData: pulumi.decodeInput(
        map['displayData'],
        (value) => pulumi.decodeObjectList(value, DisplayDataResponse.fromMap),
      ),
      inputCollectionName: pulumi.decodeInput(
        map['inputCollectionName'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      outputCollectionName: pulumi.decodeInput(
        map['outputCollectionName'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
