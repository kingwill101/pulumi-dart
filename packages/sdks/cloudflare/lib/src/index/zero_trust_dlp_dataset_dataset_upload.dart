// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ZeroTrustDlpDatasetDatasetUpload({
  final pulumi.Input<int?>? numCells,

  /// Available values: "empty", "uploading", "pending", "processing", "failed", "complete".
  final pulumi.Input<String?>? status,
  final pulumi.Input<int?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'numCells': ?numCells,
      'status': ?status,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      numCells: pulumi.decodeOptionalInput(map['numCells'], pulumi.decodeInt),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeInt),
    );
  }
}
