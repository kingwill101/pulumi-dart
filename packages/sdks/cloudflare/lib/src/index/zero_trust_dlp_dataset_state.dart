// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'zero_trust_dlp_dataset_column.dart';
import 'zero_trust_dlp_dataset_dataset.dart';
import 'zero_trust_dlp_dataset_upload.dart';

/// Input properties used for looking up and filtering ZeroTrustDlpDataset resources.
class const ZeroTrustDlpDatasetState({
  final pulumi.Input<String?>? accountId,

  /// Only applies to custom word lists.
  /// Determines if the words should be matched in a case-sensitive manner
  /// Cannot be set to false if `secret` is true or undefined
  final pulumi.Input<bool?>? caseSensitive,
  final pulumi.Input<List<ZeroTrustDlpDatasetColumn>?>? columns,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<ZeroTrustDlpDatasetDataset?>? dataset,
  final pulumi.Input<String?>? datasetId,

  /// The description of the dataset.
  final pulumi.Input<String?>? description,

  /// Dataset encoding version
  final pulumi.Input<int?>? encodingVersion,
  final pulumi.Input<int?>? maxCells,
  final pulumi.Input<String?>? name,
  final pulumi.Input<int?>? numCells,

  /// Generate a secret dataset.
  ///
  /// If true, the response will include a secret to use with the EDM encoder.
  /// If false, the response has no secret and the dataset is uploaded in plaintext.
  final pulumi.Input<bool?>? secret,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  final pulumi.Input<String?>? status,

  /// Stores when the dataset was last updated.
  ///
  /// This includes name or description changes as well as uploads.
  final pulumi.Input<String?>? updatedAt,
  final pulumi.Input<List<ZeroTrustDlpDatasetUpload>?>? uploads,

  /// The version to use when uploading the dataset.
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'caseSensitive': ?caseSensitive,
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpDatasetColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpDatasetColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': ?createdAt,
      'dataset':
          ?pulumi.Input.mapOptionalInputValue<
            ZeroTrustDlpDatasetDataset,
            Map<String, dynamic>
          >(dataset, (value) => value.toMap()),
      'datasetId': ?datasetId,
      'description': ?description,
      'encodingVersion': ?encodingVersion,
      'maxCells': ?maxCells,
      'name': ?name,
      'numCells': ?numCells,
      'secret': ?secret,
      'status': ?status,
      'updatedAt': ?updatedAt,
      'uploads':
          ?pulumi.Input.mapOptionalInputValue<
            List<ZeroTrustDlpDatasetUpload>,
            List<Map<String, dynamic>>
          >(
            uploads,
            (value) =>
                pulumi.Input.encodeList<
                  ZeroTrustDlpDatasetUpload,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      caseSensitive: pulumi.decodeOptionalInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustDlpDatasetColumn.fromMap),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataset: pulumi.decodeOptionalObjectInput(
        map['dataset'],
        ZeroTrustDlpDatasetDataset.fromMap,
      ),
      datasetId: pulumi.decodeOptionalInput(
        map['datasetId'],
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
      maxCells: pulumi.decodeOptionalInput(map['maxCells'], pulumi.decodeInt),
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
        (value) =>
            pulumi.decodeObjectList(value, ZeroTrustDlpDatasetUpload.fromMap),
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
