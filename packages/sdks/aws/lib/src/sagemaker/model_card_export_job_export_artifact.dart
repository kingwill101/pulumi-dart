// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModelCardExportJobExportArtifact({
  /// Amazon S3 URI of the exported model artifacts.
  required final pulumi.Input<String> s3ExportArtifacts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3ExportArtifacts': s3ExportArtifacts};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3ExportArtifacts: pulumi.decodeInput(
        map['s3ExportArtifacts'],
        pulumi.decodeString,
      ),
    );
  }
}
