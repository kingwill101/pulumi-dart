// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'display_data.dart';
import 'transform_summary_kind.dart';

/// Description of the type, names/ids, and input/outputs for a transform.
class const TransformSummary({
  /// Transform-specific display data.
  final pulumi.Input<List<DisplayData>?>? displayData,

  /// SDK generated id of this transform instance.
  final pulumi.Input<String?>? id,

  /// User names for all collection inputs to this transform.
  final pulumi.Input<List<String>?>? inputCollectionName,

  /// Type of transform.
  final pulumi.Input<TransformSummaryKind?>? kind,

  /// User provided name for this transform instance.
  final pulumi.Input<String?>? name,

  /// User names for all collection outputs to this transform.
  final pulumi.Input<List<String>?>? outputCollectionName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'displayData':
          ?pulumi.Input.mapOptionalInputValue<
            List<DisplayData>,
            List<Map<String, dynamic>>
          >(
            displayData,
            (value) =>
                pulumi.Input.encodeList<DisplayData, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'id': ?id,
      'inputCollectionName': ?inputCollectionName,
      'kind': ?pulumi.Input.mapOptionalInputValue<TransformSummaryKind, String>(
        kind,
        (value) => value.wireValue,
      ),
      'name': ?name,
      'outputCollectionName': ?outputCollectionName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      displayData: pulumi.decodeOptionalInput(
        map['displayData'],
        (value) => pulumi.decodeObjectList(value, DisplayData.fromMap),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      inputCollectionName: pulumi.decodeOptionalInput(
        map['inputCollectionName'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      kind: pulumi.decodeEnumOptionalInput(
        map['kind'],
        TransformSummaryKind.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      outputCollectionName: pulumi.decodeOptionalInput(
        map['outputCollectionName'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
