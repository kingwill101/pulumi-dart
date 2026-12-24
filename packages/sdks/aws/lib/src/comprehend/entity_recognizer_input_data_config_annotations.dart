// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EntityRecognizerInputDataConfigAnnotations({
  /// Location of training annotations.
  required final pulumi.Input<String> s3Uri,
  final pulumi.Input<String?>? testS3Uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3Uri': s3Uri, 'testS3Uri': ?testS3Uri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Uri: pulumi.decodeInput(map['s3Uri'], pulumi.decodeString),
      testS3Uri: pulumi.decodeOptionalInput(
        map['testS3Uri'],
        pulumi.decodeString,
      ),
    );
  }
}
