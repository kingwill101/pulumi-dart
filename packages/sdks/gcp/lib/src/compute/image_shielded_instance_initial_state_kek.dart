// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ImageShieldedInstanceInitialStateKek({
  /// The raw content in the secure keys file.
  /// A base64-encoded string.
  required final pulumi.Input<String> content,

  /// The file type of source file.
  final pulumi.Input<String?>? fileType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'content': content, 'fileType': ?fileType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      content: pulumi.decodeInput(map['content'], pulumi.decodeString),
      fileType: pulumi.decodeOptionalInput(
        map['fileType'],
        pulumi.decodeString,
      ),
    );
  }
}
