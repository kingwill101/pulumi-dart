// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of EnvironmentFile
class const EnvironmentFileResponse({
  /// The file type to use. Environment files are objects in Amazon S3. The only supported value is ``s3``.
  final pulumi.Input<String?>? type,

  /// The Amazon Resource Name (ARN) of the Amazon S3 object containing the environment variable file.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'type': ?type, 'value': ?value};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
