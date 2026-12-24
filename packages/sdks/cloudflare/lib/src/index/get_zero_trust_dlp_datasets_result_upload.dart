// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetZeroTrustDlpDatasetsResultUpload({
  required final pulumi.Input<int> numCells,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  required final pulumi.Input<String> status,
  required final pulumi.Input<int> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numCells': numCells,
      'status': status,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numCells: pulumi.decodeInput(map['numCells'], pulumi.decodeInt),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      version: pulumi.decodeInput(map['version'], pulumi.decodeInt),
    );
  }
}
