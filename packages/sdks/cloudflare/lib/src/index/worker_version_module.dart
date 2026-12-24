// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkerVersionModule({
  /// The base64-encoded module content.
  final pulumi.Input<String?>? contentBase64,

  /// The file path of the module content.
  final pulumi.Input<String?>? contentFile,

  /// The SHA-256 hash of the module content.
  final pulumi.Input<String?>? contentSha256,

  /// The content type of the module.
  required final pulumi.Input<String> contentType,

  /// The name of the module.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contentBase64': ?contentBase64,
      'contentFile': ?contentFile,
      'contentSha256': ?contentSha256,
      'contentType': contentType,
      'name': name,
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
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
