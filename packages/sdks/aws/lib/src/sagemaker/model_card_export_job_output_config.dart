// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ModelCardExportJobOutputConfig({
  /// Amazon S3 output path.
  required final pulumi.Input<String> s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3OutputPath': s3OutputPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3OutputPath: pulumi.decodeInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
    );
  }
}
