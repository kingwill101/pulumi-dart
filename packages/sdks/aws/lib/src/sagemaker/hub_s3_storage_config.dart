// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const HubS3StorageConfig({
  /// The Amazon S3 bucket prefix for hosting hub content.interface.
  final pulumi.Input<String?>? s3OutputPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'s3OutputPath': ?s3OutputPath};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3OutputPath: pulumi.decodeOptionalInput(
        map['s3OutputPath'],
        pulumi.decodeString,
      ),
    );
  }
}
