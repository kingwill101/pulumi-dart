// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ContainerUpload({
  /// Literal string value to use as the object content, which will be uploaded as UTF-8-encoded text. Conflicts with `contentBase64` & `source`
  final pulumi.Input<String?>? content,

  /// Base64-encoded data that will be decoded and uploaded as raw bytes for the object content. This allows safely uploading non-UTF8 binary data, but is recommended only for larger binary content such as the result of the `base64encode` interpolation function. See here for the reason. Conflicts with `content` & `source`
  final pulumi.Input<String?>? contentBase64,

  /// If `true`, the file will be uploaded with user executable permission. Defaults to `false`.
  final pulumi.Input<bool?>? executable,

  /// Path to the file in the container where is upload goes to
  required final pulumi.Input<String> file,

  /// The group of the file in the container. Names are resolved using the Terraform host's group database; numeric IDs can be used directly.
  final pulumi.Input<String?>? group,

  /// The owner of the file in the container. Names are resolved using the Terraform host's user database; numeric IDs can be used directly.
  final pulumi.Input<String?>? owner,

  /// The permission mode for the file in the container. Has precedence over `executable`.
  final pulumi.Input<String?>? permissions,

  /// A filename that references a file which will be uploaded as the object content. This allows for large file uploads that do not get stored in state. Conflicts with `content` & `contentBase64`
  final pulumi.Input<String?>? source,

  /// If using `source`, this will force an update if the file content has updated but the filename has not.
  final pulumi.Input<String?>? sourceHash,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'content': ?content,
      'contentBase64': ?contentBase64,
      'executable': ?executable,
      'file': file,
      'group': ?group,
      'owner': ?owner,
      'permissions': ?permissions,
      'source': ?source,
      'sourceHash': ?sourceHash,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeOptionalInput(map['content'], pulumi.decodeString),
      contentBase64: pulumi.decodeOptionalInput(
        map['contentBase64'],
        pulumi.decodeString,
      ),
      executable: pulumi.decodeOptionalInput(
        map['executable'],
        pulumi.decodeBool,
      ),
      file: pulumi.decodeInput(map['file'], pulumi.decodeString),
      group: pulumi.decodeOptionalInput(map['group'], pulumi.decodeString),
      owner: pulumi.decodeOptionalInput(map['owner'], pulumi.decodeString),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalInput(map['source'], pulumi.decodeString),
      sourceHash: pulumi.decodeOptionalInput(
        map['sourceHash'],
        pulumi.decodeString,
      ),
    );
  }
}
