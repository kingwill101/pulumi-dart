// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkersScriptFiles({
  /// Base64-encoded file content.
  final pulumi.Input<String?>? contentBase64,

  /// Path to the file content.
  final pulumi.Input<String?>? contentFile,

  /// SHA-256 hash of the file content, used to detect changes and remote drift.
  final pulumi.Input<String?>? contentSha256,

  /// Content type of the file, such as `application/wasm`, `text/plain`, or `application/octet-stream`.
  required final pulumi.Input<String> contentType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentBase64': ?contentBase64,
      'contentFile': ?contentFile,
      'contentSha256': ?contentSha256,
      'contentType': contentType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contentBase64: pulumi.decodeOptionalInput(
        map['contentBase64'],
        pulumi.decodeString,
      ),
      contentFile: pulumi.decodeOptionalInput(
        map['contentFile'],
        pulumi.decodeString,
      ),
      contentSha256: pulumi.decodeOptionalInput(
        map['contentSha256'],
        pulumi.decodeString,
      ),
      contentType: pulumi.decodeInput(map['contentType'], pulumi.decodeString),
    );
  }
}
