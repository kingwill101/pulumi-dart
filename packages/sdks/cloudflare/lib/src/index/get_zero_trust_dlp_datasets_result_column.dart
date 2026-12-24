// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpDatasetsResultColumn({
  required final pulumi.Input<String> entryId,
  required final pulumi.Input<String> headerName,
  required final pulumi.Input<int> numCells,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  required final pulumi.Input<String> uploadStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'entryId': entryId,
      'headerName': headerName,
      'numCells': numCells,
      'uploadStatus': uploadStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      entryId: pulumi.decodeInput(map['entryId'], pulumi.decodeString),
      headerName: pulumi.decodeInput(map['headerName'], pulumi.decodeString),
      numCells: pulumi.decodeInput(map['numCells'], pulumi.decodeInt),
      uploadStatus: pulumi.decodeInput(
        map['uploadStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
