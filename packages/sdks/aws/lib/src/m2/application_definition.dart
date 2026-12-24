// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationDefinition({
  /// JSON application definition. Either this or `s3Location` must be specified.
  final pulumi.Input<String?>? content,

  /// Location of the application definition in S3. Either this or `content` must be specified.
  final pulumi.Input<String?>? s3Location,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': ?content, 's3Location': ?s3Location};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      s3Location: pulumi.decodeOptionalInput(
        map['s3Location'],
        pulumi.decodeString,
      ),
    );
  }
}
