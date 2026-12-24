// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiRagFileGcsSource({
  /// The Cloud Storage URI of the file to import, for example
  /// `gs://my-bucket/my-file.pdf`. Must reference a single file; directories
  /// and wildcards are not supported because each resource manages one RagFile.
  required final pulumi.Input<String> uris,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'uris': uris};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(uris: pulumi.decodeInput(map['uris'], pulumi.decodeString));
  }
}
