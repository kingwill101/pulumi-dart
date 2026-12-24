// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AssetContentFileBody({
  /// Base64-encoded binary file content.
  final pulumi.Input<String?>? bytes,

  /// Text file content.
  final pulumi.Input<String?>? text,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bytes': ?bytes, 'text': ?text};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bytes: pulumi.decodeOptionalInput(map['bytes'], pulumi.decodeString),
      text: pulumi.decodeOptionalInput(map['text'], pulumi.decodeString),
    );
  }
}
