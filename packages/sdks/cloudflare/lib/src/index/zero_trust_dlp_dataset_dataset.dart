// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_dataset_dataset_column.dart';
import 'zero_trust_dlp_dataset_dataset_upload.dart';

class const ZeroTrustDlpDatasetDataset({
  final pulumi.Input<bool?>? caseSensitive,
  final pulumi.Input<List<ZeroTrustDlpDatasetDatasetColumn>?>? columns,
  final pulumi.Input<String?>? createdAt,

  /// The description of the dataset.
  final pulumi.Input<String?>? description,
  final pulumi.Input<int?>? encodingVersion,
  final pulumi.Input<String?>? id,
  final pulumi.Input<String?>? name,
  final pulumi.Input<int?>? numCells,
  final pulumi.Input<bool?>? secret,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  final pulumi.Input<String?>? status,

  /// Stores when the dataset was last updated.
  final pulumi.Input<String?>? updatedAt,
  final pulumi.Input<List<ZeroTrustDlpDatasetDatasetUpload>?>? uploads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': ?caseSensitive,
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpDatasetDatasetColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpDatasetDatasetColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'description': ?description,
      'encodingVersion': ?encodingVersion,
      'id': ?id,
      'name': ?name,
      'numCells': ?numCells,
      'secret': ?secret,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'uploads':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpDatasetDatasetUpload>,
            List<Map<String, dynamic>>
          >(
            uploads,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpDatasetDatasetUpload,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpDatasetDatasetColumn.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encodingVersion: pulumi.decodeOptionalInput(
        map['encodingVersion'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      numCells: pulumi.decodeOptionalInput(map['numCells'], pulumi.decodeInt),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeBool),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      uploads: pulumi.decodeOptionalInput(
        map['uploads'],
        (value) => pulumi.decodeObjectList(
          value,
          ZeroTrustDlpDatasetDatasetUpload.fromMap,
        ),
      ),
    );
  }
}
