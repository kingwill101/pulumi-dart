// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Source of the Cloud Storage file to be imported.
class const GoogleCloudDatalabelingV1beta1GcsSourceResponse({
  /// The input URI of source file. This must be a Cloud Storage path (`gs://...`).
  required final pulumi.Input<String> inputUri,

  /// The format of the source file. Only "text/csv" is supported.
  required final pulumi.Input<String> mimeType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'inputUri': inputUri, 'mimeType': mimeType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      inputUri: pulumi.decodeInput(map['inputUri'], pulumi.decodeString),
      mimeType: pulumi.decodeInput(map['mimeType'], pulumi.decodeString),
    );
  }
}
