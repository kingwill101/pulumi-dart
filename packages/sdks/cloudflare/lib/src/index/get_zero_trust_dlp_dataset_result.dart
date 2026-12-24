// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_dataset_column.dart';
import 'get_zero_trust_dlp_dataset_upload.dart';

/// Result data returned by getZeroTrustDlpDataset.
class const GetZeroTrustDlpDatasetResult({
  final String? accountId,
  final bool? caseSensitive,
  final List<GetZeroTrustDlpDatasetColumn>? columns,
  final String? createdAt,
  final String? datasetId,

  /// The description of the dataset.
  final String? description,
  final int? encodingVersion,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final int? numCells,
  final bool? secret,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  final String? status,

  /// Stores when the dataset was last updated.
  final String? updatedAt,
  final List<GetZeroTrustDlpDatasetUpload>? uploads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'caseSensitive': ?caseSensitive,
      'columns': ?switch (columns) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpDatasetColumn,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'createdAt': ?createdAt,
      'datasetId': ?datasetId,
      'description': ?description,
      'encodingVersion': ?encodingVersion,
      'id': ?id,
      'name': ?name,
      'numCells': ?numCells,
      'secret': ?secret,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'uploads': ?switch (uploads) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetZeroTrustDlpDatasetUpload,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      caseSensitive: pulumi.decodeOptional(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      columns: pulumi.decodeOptional(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDatasetColumn.fromMap,
        ),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      datasetId: pulumi.decodeOptional(map['datasetId'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      encodingVersion: pulumi.decodeOptional(
        map['encodingVersion'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      numCells: pulumi.decodeOptional(map['numCells'], pulumi.decodeInt),
      secret: pulumi.decodeOptional(map['secret'], pulumi.decodeBool),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      uploads: pulumi.decodeOptional(
        map['uploads'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDatasetUpload.fromMap,
        ),
      ),
    );
  }
}
