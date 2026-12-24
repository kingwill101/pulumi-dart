// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// A lightweight description of a file.
class const ApigatewayApiConfigFileApigatewayV1beta({
  /// The bytes that constitute the file.
  final pulumi.Input<String?>? contents,

  /// The file path (full or relative path). This is typically the path of the file when it is uploaded.
  final pulumi.Input<String?>? path,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'contents': ?contents, 'path': ?path};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contents: pulumi.decodeOptionalInput(
        map['contents'],
        pulumi.decodeString,
      ),
      path: pulumi.decodeOptionalInput(map['path'], pulumi.decodeString),
    );
  }
}
