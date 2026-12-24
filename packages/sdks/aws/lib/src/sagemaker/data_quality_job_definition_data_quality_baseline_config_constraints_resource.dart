// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DataQualityJobDefinitionDataQualityBaselineConfigConstraintsResource({
  /// The Amazon S3 URI for the constraints resource.
  final pulumi.Input<String?>? s3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3Uri': ?s3Uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Uri: pulumi.decodeOptionalInput(map['s3Uri'], pulumi.decodeString),
    );
  }
}
