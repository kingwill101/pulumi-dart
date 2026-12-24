// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zero_trust_dlp_datasets_result_column.dart';
import 'get_zero_trust_dlp_datasets_result_upload.dart';

class const GetZeroTrustDlpDatasetsResult({
  required final pulumi.Input<bool> caseSensitive,
  required final pulumi.Input<List<GetZeroTrustDlpDatasetsResultColumn>>
  columns,
  required final pulumi.Input<String> createdAt,

  /// The description of the dataset.
  required final pulumi.Input<String> description,
  required final pulumi.Input<int> encodingVersion,
  required final pulumi.Input<String> id,
  required final pulumi.Input<String> name,
  required final pulumi.Input<int> numCells,
  required final pulumi.Input<bool> secret,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  required final pulumi.Input<String> status,

  /// Stores when the dataset was last updated.
  required final pulumi.Input<String> updatedAt,
  required final pulumi.Input<List<GetZeroTrustDlpDatasetsResultUpload>>
  uploads,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caseSensitive': caseSensitive,
      'columns':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpDatasetsResultColumn>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpDatasetsResultColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createdAt': createdAt,
      'description': description,
      'encodingVersion': encodingVersion,
      'id': id,
      'name': name,
      'numCells': numCells,
      'secret': secret,
      'status': status,
      'updatedAt': updatedAt,
      'uploads':
          pulumi.Input.mapInputValue<
            List<GetZeroTrustDlpDatasetsResultUpload>,
            List<Map<String, dynamic>>
          >(
            uploads,
            (value) =>
                pulumi.Input.encodeList<
                  GetZeroTrustDlpDatasetsResultUpload,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caseSensitive: pulumi.decodeInput(
        map['caseSensitive'],
        pulumi.decodeBool,
      ),
      columns: pulumi.decodeInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDatasetsResultColumn.fromMap,
        ),
      ),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      encodingVersion: pulumi.decodeInput(
        map['encodingVersion'],
        pulumi.decodeInt,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numCells: pulumi.decodeInput(map['numCells'], pulumi.decodeInt),
      secret: pulumi.decodeInput(map['secret'], pulumi.decodeBool),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
      uploads: pulumi.decodeInput(
        map['uploads'],
        (value) => pulumi.decodeObjectList(
          value,
          GetZeroTrustDlpDatasetsResultUpload.fromMap,
        ),
      ),
    );
  }
}
