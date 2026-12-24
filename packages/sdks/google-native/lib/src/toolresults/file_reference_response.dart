// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A reference to a file.
class const FileReferenceResponse({
  /// The URI of a file stored in Google Cloud Storage. For example: http://storage.googleapis.com/mybucket/path/to/test.xml or in gsutil format: gs://mybucket/path/to/test.xml with version-specific info, gs://mybucket/path/to/test.xml#1360383693690000 An INVALID_ARGUMENT error will be returned if the URI format is not supported. - In response: always set - In create/update request: always set
  required final pulumi.Input<String> fileUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'fileUri': fileUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fileUri: pulumi.decodeInput(map['fileUri'], pulumi.decodeString),
    );
  }
}
