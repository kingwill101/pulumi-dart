// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowSourceFlowConfigSourceConnectorPropertiesS3S3InputFormatConfig({
  /// File type that Amazon AppFlow gets from your Amazon S3 bucket. Valid values are `CSV` and `JSON`.
  final pulumi.Input<String?>? s3InputFileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3InputFileType': ?s3InputFileType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3InputFileType: pulumi.decodeOptionalInput(
        map['s3InputFileType'],
        pulumi.decodeString,
      ),
    );
  }
}
