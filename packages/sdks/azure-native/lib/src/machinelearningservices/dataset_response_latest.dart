// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_response_data_path.dart';
import 'dataset_state_response.dart';
import 'user_info_response.dart';

/// Last created Dataset definition.
class const DatasetResponseLatest({
  /// User who created.
  final pulumi.Input<UserInfoResponse?>? createdBy,

  /// The dataset creation time (UTC).
  required final pulumi.Input<String> createdTime,

  /// Datastore and reference to location of data such as relativePath, Sql Query and etc.
  final pulumi.Input<DatasetResponseDataPath?>? dataPath,

  /// Dataflow Json
  required final pulumi.Input<String> dataflow,

  /// Dataset state
  final pulumi.Input<DatasetStateResponse?>? datasetDefinitionState,

  /// Unique Dataset identifier.
  required final pulumi.Input<String> datasetId,

  /// Description about the dataset.
  required final pulumi.Input<String> description,

  /// eTag description
  required final pulumi.Input<String> etag,

  /// Dataset FileType, specified by user.
  required final pulumi.Input<String> fileType,

  /// The dataset last modified time (UTC).
  required final pulumi.Input<String> modifiedTime,

  /// Summary of Definition changes.
  required final pulumi.Input<String> notes,

  /// Indicates how the source data is partitioned. This is defined to filter on a range of partitioned data before performing actions or materialization.
  required final pulumi.Input<bool> partitionFormatInPath,

  /// Properties stores information like name of time series column for time series dataset.
  final pulumi.Input<Map<String, dynamic>?>? properties,

  /// Indicates the saved dataset this definition is mapping to, populated on Get.
  required final pulumi.Input<String> savedDatasetId,

  /// Tags associated with the dataset.
  required final pulumi.Input<Map<String, String>> tags,

  /// Telemetry information about the dataset including information like which service the dataset was created from.
  required final pulumi.Input<Map<String, String>> telemetryInfo,

  /// Whether to use description and tags from the definition level as opposed to dataset level (old behavior).
  required final pulumi.Input<bool> useDescriptionTagsFromDefinition,

  /// An identifier uniquely identifies a definition change.
  required final pulumi.Input<String> versionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdBy':
          ?pulumi.Input.mapOptionalInputValue<
            UserInfoResponse,
            Map<String, dynamic>
          >(createdBy, (value) => value.toMap()),
      'createdTime': createdTime,
      'dataPath':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetResponseDataPath,
            Map<String, dynamic>
          >(dataPath, (value) => value.toMap()),
      'dataflow': dataflow,
      'datasetDefinitionState':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetStateResponse,
            Map<String, dynamic>
          >(datasetDefinitionState, (value) => value.toMap()),
      'datasetId': datasetId,
      'description': description,
      'etag': etag,
      'fileType': fileType,
      'modifiedTime': modifiedTime,
      'notes': notes,
      'partitionFormatInPath': partitionFormatInPath,
      'properties': ?properties,
      'savedDatasetId': savedDatasetId,
      'tags': tags,
      'telemetryInfo': telemetryInfo,
      'useDescriptionTagsFromDefinition': useDescriptionTagsFromDefinition,
      'versionId': versionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdBy: pulumi.decodeOptionalObjectInput(
        map['createdBy'],
        UserInfoResponse.fromMap,
      ),
      createdTime: pulumi.decodeInput(map['createdTime'], pulumi.decodeString),
      dataPath: pulumi.decodeOptionalObjectInput(
        map['dataPath'],
        DatasetResponseDataPath.fromMap,
      ),
      dataflow: pulumi.decodeInput(map['dataflow'], pulumi.decodeString),
      datasetDefinitionState: pulumi.decodeOptionalObjectInput(
        map['datasetDefinitionState'],
        DatasetStateResponse.fromMap,
      ),
      datasetId: pulumi.decodeInput(map['datasetId'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      fileType: pulumi.decodeInput(map['fileType'], pulumi.decodeString),
      modifiedTime: pulumi.decodeInput(
        map['modifiedTime'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeInput(map['notes'], pulumi.decodeString),
      partitionFormatInPath: pulumi.decodeInput(
        map['partitionFormatInPath'],
        pulumi.decodeBool,
      ),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      savedDatasetId: pulumi.decodeInput(
        map['savedDatasetId'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      telemetryInfo: pulumi.decodeInput(
        map['telemetryInfo'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      useDescriptionTagsFromDefinition: pulumi.decodeInput(
        map['useDescriptionTagsFromDefinition'],
        pulumi.decodeBool,
      ),
      versionId: pulumi.decodeInput(map['versionId'], pulumi.decodeString),
    );
  }
}
