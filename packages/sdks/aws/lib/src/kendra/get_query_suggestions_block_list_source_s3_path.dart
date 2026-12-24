// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetQuerySuggestionsBlockListSourceS3Path({
  /// Name of the S3 bucket that contains the file.
  required final pulumi.Input<String> bucket,

  /// Name of the file.
  required final pulumi.Input<String> key,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucket': bucket, 'key': key};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
    );
  }
}
