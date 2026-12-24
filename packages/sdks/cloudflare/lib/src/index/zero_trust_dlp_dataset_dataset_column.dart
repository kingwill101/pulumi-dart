// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpDatasetDatasetColumn({
  final pulumi.Input<String?>? entryId,
  final pulumi.Input<String?>? headerName,
  final pulumi.Input<int?>? numCells,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  final pulumi.Input<String?>? uploadStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entryId': ?entryId,
      'headerName': ?headerName,
      'numCells': ?numCells,
      'uploadStatus': ?uploadStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entryId: pulumi.decodeOptionalInput(map['entryId'], pulumi.decodeString),
      headerName: pulumi.decodeOptionalInput(
        map['headerName'],
        pulumi.decodeString,
      ),
      numCells: pulumi.decodeOptionalInput(map['numCells'], pulumi.decodeInt),
      uploadStatus: pulumi.decodeOptionalInput(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
