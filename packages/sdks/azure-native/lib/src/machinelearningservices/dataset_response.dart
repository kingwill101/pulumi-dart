// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_response_latest.dart';
import 'dataset_state_response.dart';

/// Machine Learning dataset object.
class const DatasetResponse({
  /// The dataset creation time (UTC).
  required final pulumi.Input<String> createdTime,

  /// Unique Dataset identifier.
  required final pulumi.Input<String> datasetId,

  /// Dataset state
  final pulumi.Input<DatasetStateResponse?>? datasetState,

  /// Dataset Type.
  required final pulumi.Input<String> datasetType,

  /// Name of the default compute to be used for any Dataset actions (such as Profile, Write).
  required final pulumi.Input<String> defaultCompute,

  /// Description about this dataset version.
  required final pulumi.Input<String> description,

  /// eTag description
  required final pulumi.Input<String> etag,

  /// Flag to hide Dataset in UI
  required final pulumi.Input<bool> isVisible,

  /// Last created Dataset definition.
  final pulumi.Input<DatasetResponseLatest?>? latest,

  /// The dataset last modified time (UTC).
  required final pulumi.Input<String> modifiedTime,

  /// Unique dataset name
  required final pulumi.Input<String> name,

  /// Tags for this dataset version.
  required final pulumi.Input<Map<String, String>> tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdTime': createdTime,
      'datasetId': datasetId,
      'datasetState':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetStateResponse,
            Map<String, dynamic>
          >(datasetState, (value) => value.toMap()),
      'datasetType': datasetType,
      'defaultCompute': defaultCompute,
      'description': description,
      'etag': etag,
      'isVisible': isVisible,
      'latest':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetResponseLatest,
            Map<String, dynamic>
          >(latest, (value) => value.toMap()),
      'modifiedTime': modifiedTime,
      'name': name,
      'tags': tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      datasetState: pulumi.decodeOptionalObjectInput(
        map['datasetState'],
        DatasetStateResponse.fromMap,
      ),
      datasetType: pulumi.decodeInput(map['datasetType'], pulumi.decodeString),
      defaultCompute: pulumi.decodeInput(
        map['defaultCompute'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      isVisible: pulumi.decodeInput(map['isVisible'], pulumi.decodeBool),
      latest: pulumi.decodeOptionalObjectInput(
        map['latest'],
        DatasetResponseLatest.fromMap,
      ),
      modifiedTime: pulumi.decodeInput(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
